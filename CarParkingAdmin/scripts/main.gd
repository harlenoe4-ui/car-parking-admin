extends Node3D

var car: Node3D
var camera: Camera3D
var speed := 0.0
var steering := 0.0
var drive_forward := false
var drive_reverse := false
var turn_left := false
var turn_right := false
var admin_panel: Panel
var ui_layer: CanvasLayer
var status_label: Label
var admin_user := "admin"
var admin_pass := "CHANGE_THIS_PASSWORD"

func _ready() -> void:
    _make_world()
    _make_car()
    _make_camera()
    _make_ui()

func _process(delta: float) -> void:
    var throttle := 0.0
    if drive_forward: throttle += 1.0
    if drive_reverse: throttle -= 1.0
    speed = move_toward(speed, throttle * 12.0, delta * 8.0)
    var steer_input := 0.0
    if turn_left: steer_input += 1.0
    if turn_right: steer_input -= 1.0
    if abs(speed) > 0.15:
        car.rotate_y(steer_input * delta * 1.4 * sign(speed))
    car.translate(Vector3(0, 0, -speed * delta))
    camera.global_position = camera.global_position.lerp(
        car.global_position + car.global_transform.basis * Vector3(0, 5.0, 10.0), delta * 4.0
    )
    camera.look_at(car.global_position + Vector3(0, 1.0, 0), Vector3.UP)

func _make_world() -> void:
    var env := WorldEnvironment.new()
    var environment := Environment.new()
    environment.background_mode = Environment.BG_SKY
    environment.sky = Sky.new()
    environment.sky.sky_material = ProceduralSkyMaterial.new()
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.65, 0.72, 0.82)
    environment.ambient_light_energy = 0.7
    env.environment = environment
    add_child(env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -30, 0)
    sun.light_energy = 1.25
    add_child(sun)

    var ground := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(180, 180)
    ground.mesh = plane
    var ground_mat := StandardMaterial3D.new()
    ground_mat.albedo_color = Color(0.16, 0.19, 0.20)
    ground_mat.roughness = 0.95
    ground.material_override = ground_mat
    ground.position.y = -0.12
    add_child(ground)

    # Parking-lot lanes and simple buildings for a first playable blockout.
    for i in range(-5, 6):
        var line := MeshInstance3D.new()
        var box := BoxMesh.new()
        box.size = Vector3(0.12, 0.015, 28)
        line.mesh = box
        var mat := StandardMaterial3D.new()
        mat.albedo_color = Color(0.95, 0.88, 0.55)
        line.material_override = mat
        line.position = Vector3(i * 3.2, 0.01, -5)
        add_child(line)
    for i in range(6):
        var building := MeshInstance3D.new()
        var bmesh := BoxMesh.new()
        bmesh.size = Vector3(8, randf_range(5, 11), 8)
        building.mesh = bmesh
        var bmat := StandardMaterial3D.new()
        bmat.albedo_color = Color(0.28 + i * 0.025, 0.34, 0.40)
        building.material_override = bmat
        building.position = Vector3(-25 + i * 10, bmesh.size.y / 2.0, -28)
        add_child(building)

func _make_car() -> void:
    car = Node3D.new()
    car.position = Vector3(0, 0.55, 0)
    add_child(car)

    var body := MeshInstance3D.new()
    var body_mesh := BoxMesh.new()
    body_mesh.size = Vector3(1.9, 0.55, 4.0)
    body.mesh = body_mesh
    var paint := StandardMaterial3D.new()
    paint.albedo_color = Color(0.08, 0.32, 0.88)
    paint.metallic = 0.55
    paint.roughness = 0.28
    body.material_override = paint
    body.position.y = 0.25
    car.add_child(body)

    var cabin := MeshInstance3D.new()
    var cabin_mesh := BoxMesh.new()
    cabin_mesh.size = Vector3(1.55, 0.62, 1.85)
    cabin.mesh = cabin_mesh
    var glass := StandardMaterial3D.new()
    glass.albedo_color = Color(0.08, 0.13, 0.18)
    glass.metallic = 0.25
    cabin.material_override = glass
    cabin.position = Vector3(0, 0.82, -0.25)
    car.add_child(cabin)

    for x in [-0.98, 0.98]:
        for z in [-1.25, 1.25]:
            var wheel := MeshInstance3D.new()
            var cylinder := CylinderMesh.new()
            cylinder.top_radius = 0.38
            cylinder.bottom_radius = 0.38
            cylinder.height = 0.22
            wheel.mesh = cylinder
            wheel.rotation_degrees.z = 90
            wheel.position = Vector3(x, -0.05, z)
            var rubber := StandardMaterial3D.new()
            rubber.albedo_color = Color(0.035, 0.035, 0.04)
            wheel.material_override = rubber
            car.add_child(wheel)

func _make_camera() -> void:
    camera = Camera3D.new()
    camera.position = Vector3(0, 5, 10)
    camera.fov = 70
    add_child(camera)
    camera.current = true

func _make_ui() -> void:
    ui_layer = CanvasLayer.new()
    add_child(ui_layer)
    var layer := ui_layer

    var title := Label.new()
    title.text = "CAR PARKING ADMIN  •  PROTOTYPE"
    title.position = Vector2(18, 14)
    title.add_theme_font_size_override("font_size", 20)
    layer.add_child(title)

    status_label = Label.new()
    status_label.text = "Vitesse : 0 km/h  |  Prototype 3D"
    status_label.position = Vector2(18, 46)
    layer.add_child(status_label)

    var controls := HBoxContainer.new()
    controls.position = Vector2(18, 500)
    controls.add_theme_constant_override("separation", 12)
    layer.add_child(controls)
    _add_hold_button(controls, "◀", "left")
    _add_hold_button(controls, "▶", "right")
    _add_hold_button(controls, "▲", "forward")
    _add_hold_button(controls, "▼", "reverse")

    var admin_button := Button.new()
    admin_button.text = "ADMIN"
    admin_button.position = Vector2(850, 18)
    admin_button.size = Vector2(120, 48)
    admin_button.pressed.connect(_show_admin_login)
    layer.add_child(admin_button)

func _add_hold_button(parent: HBoxContainer, caption: String, action: String) -> void:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(74, 62)
    button.button_down.connect(func(): _set_control(action, true))
    button.button_up.connect(func(): _set_control(action, false))
    parent.add_child(button)

func _set_control(action: String, pressed: bool) -> void:
    match action:
        "left": turn_left = pressed
        "right": turn_right = pressed
        "forward": drive_forward = pressed
        "reverse": drive_reverse = pressed

func _show_admin_login() -> void:
    if admin_panel:
        admin_panel.queue_free()
    admin_panel = Panel.new()
    admin_panel.position = Vector2(330, 150)
    admin_panel.size = Vector2(360, 270)
    ui_layer.add_child(admin_panel)
    var title := Label.new()
    title.text = "Connexion administrateur"
    title.position = Vector2(22, 16)
    admin_panel.add_child(title)

    var user_field := LineEdit.new()
    user_field.placeholder_text = "Identifiant"
    user_field.position = Vector2(22, 58)
    user_field.size = Vector2(310, 42)
    admin_panel.add_child(user_field)

    var pass_field := LineEdit.new()
    pass_field.placeholder_text = "Mot de passe"
    pass_field.secret = true
    pass_field.position = Vector2(22, 110)
    pass_field.size = Vector2(310, 42)
    admin_panel.add_child(pass_field)

    var message := Label.new()
    message.position = Vector2(22, 210)
    message.size = Vector2(315, 38)
    admin_panel.add_child(message)

    var login := Button.new()
    login.text = "Se connecter"
    login.position = Vector2(22, 164)
    login.size = Vector2(145, 38)
    login.pressed.connect(func():
        if user_field.text == admin_user and pass_field.text == admin_pass:
            message.text = "Accès admin accordé (prototype)."
        else:
            message.text = "Identifiants incorrects."
    )
    admin_panel.add_child(login)

    var close := Button.new()
    close.text = "Fermer"
    close.position = Vector2(187, 164)
    close.size = Vector2(145, 38)
    close.pressed.connect(func(): admin_panel.queue_free())
    admin_panel.add_child(close)
