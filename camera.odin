package main

import m "core:math"
import rl "vendor:raylib"

camera := Camera {
	position         = {0, 0, 0},
	up               = {0, 1, 0},
	fovy             = 45,
	look_sensitivity = 10,
	pitch            = 0,
	yaw              = 0,
	transation_speed = 5,
}

compass := Compass {
	forward = {0, 0, 1},
	right   = {1, 0, 0},
	yaw     = 0,
}

Compass :: struct {
	forward: Vec3,
	right:   Vec3,
	up:      Vec3,
	yaw:     f32,
}

Camera :: struct {
	using raw:        rl.Camera3D,
	look_sensitivity: f32,
	pitch:            f32,
	yaw:              f32,
	current_pitch:    f32,
	current_yaw:      f32,
	forward:          Vec3,
	right:            Vec3,
	transation_speed: f32,
}

update_camera :: proc() {
	frametime := rl.GetFrameTime()
	camera := &camera
	rot_delta: f32


	// Lerping rot values
	yaw_difference := m.abs(m.abs(camera.yaw) - m.abs(compass.yaw))
	pitch_difference := m.abs(m.abs(camera.current_pitch) - m.abs(camera.pitch))

	if yaw_difference > 0.002 {
		camera.yaw = m.lerp(camera.yaw, compass.yaw, frametime * camera.transation_speed)
	} else {
		camera.yaw = compass.yaw
	}

	if pitch_difference > 0.002 {
		camera.current_pitch = m.lerp(
			camera.current_pitch,
			camera.pitch,
			frametime * camera.transation_speed,
		)
	} else {
		camera.current_pitch = camera.pitch
	}

	forward := l.normalize(
		Vec3 {
			m.cos(camera.yaw) * m.cos(camera.current_pitch),
			m.sin(camera.current_pitch),
			m.sin(camera.yaw) * m.cos(camera.current_pitch),
		},
	)
	right := l.normalize(l.cross(forward, Vec3{0, 1, 0}))


	camera.forward = forward
	camera.right = right
	camera.target = camera.position + forward
}

interpolate_vector :: proc(vector: Vec3) -> Vec3 {
	true_vec := (compass.forward * vector.z) + (compass.camera.right * vector.x)
	true_vec.y = 0
	return l.normalize0(true_vec)
}

rotate_camera :: proc(delta: f32) {
	compass.yaw += delta * m.to_radians_f32(22.5)
	compass.forward := l.normalize(Vec3{m.cos(compass.yaw), 0, m.sin(compass.yaw)})
	compass.right := l.normalize(l.cross(compass.forward, Vec3{0, 1, 0}))
}
