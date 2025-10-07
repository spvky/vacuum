package main

import "core:math"
import l "core:math/linalg"

TICK_RATE: f32 : 1 / 120

SURFACE_FLAG_X_PROJECTION :: 1

player_pos: Vec3
player_velocity: Vec3
player_delta: Vec3
static_geometry: [dynamic]Triangle

Vec3 :: [3]f32
Triangle :: struct {
	points: [3]Vec3,
	normal: Vec3,
	min:    Vec3,
	max:    Vec3,
	flags:  u8,
}

Triangle_Type :: enum {
	Wall,
	Floor,
	Ceiling,
}

triangle_type :: proc(t: Triangle) -> Triangle_Type {
	if t.w.y > 0.01 {
		return .Floor
	} else if t.w.y < -0.01 {
		return .Ceiling
	} else {
		return .Wall
	}
}

calculate_triangle_limits :: proc(t: ^Triangle) {
	min := {math.F32_MIN, math.F32_MIN, math.F32_MIN}
	max := {math.F32_MAX, math.F32_MAX, math.F32_MAX}
	for i in 0 ..< 3 {
		min.x = math.min(t.points[i].x, min.x)
		min.y = math.min(t.points[i].y, min.y)
		min.z = math.min(t.points[i].z, min.z)
		max.x = math.max(t.points[i].x, max.x)
		max.y = math.max(t.points[i].y, max.y)
		max.z = math.max(t.points[i].z, max.z)
	}
	t.min = min
	t.max = max
}

player_static_collision :: proc() {
	for t in static_geometry {
		if player_pos.y < t.min.y || player_pos.y > t.max.y {
			continue
		}

		px := player_pos.x
		pz := player_pos.z
		y: f32 // not sure where to get this

		if t.flags & SURFACE_FLAG_X_PROJECTION {
			// Z values for the wall
			z1 := -t.points[0].z
			z2 := -t.points[1].z
			z3 := -t.points[2].z
			// Y values for the wall
			y1 := t.points[0].y
			y2 := t.points[1].y
			y3 := t.points[2].y

			if t.normal.x > 0 {
				if ((y1 - y) * (z2 - z1) - (z1 - px) * (y2 - y1) > 0) {
					continue
				}
				if ((y2 - y) * (z3 - z2) - (w2 - px) * (y3 - y2) > 0) {
					continue
				}
				if ((y3 - y) * (z1 - z3) - (w3 - px) * (y1 - y3) > 0) {
					continue
				}
			} else {
				if ((y1 - y) * (z2 - z1) - (z1 - px) * (y2 - y1) < 0) {
					continue
				}
				if ((y2 - y) * (z3 - z2) - (w2 - px) * (y3 - y2) < 0) {
					continue
				}
				if ((y3 - y) * (z1 - z3) - (w3 - px) * (y1 - y3) < 0) {
					continue
				}
			}
		} else {
			// X values for the wall
			x1 := -t.points[0].x
			x2 := -t.points[1].x
			x3 := -t.points[2].x
			// Y values for the wall
			y1 := t.points[0].y
			y2 := t.points[1].y
			y3 := t.points[2].y
		}


	}
}
