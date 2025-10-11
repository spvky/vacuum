package main

import c "collision"
import "core:math"
import l "core:math/linalg"

TICK_RATE: f32 : 1 / 120

SURFACE_FLAG_X_PROJECTION :: 1

player_pos: Vec3
player_velocity: Vec3
player_delta: Vec3

Vec3 :: [3]f32

test :: proc() {
	a := c.Sphere{}
}
