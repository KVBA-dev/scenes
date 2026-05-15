package main

import rl "vendor:raylib"
import "scenes"

Scene3_Data :: struct {
	state: bool,
	min: rl.Vector2,
	max: rl.Vector2,
}

SCENE_3 :: scenes.Scene {
	init = scene3_init,
	update = scene3_update,
	render = scene3_render,
	cleanup = scene3_cleanup,
}

scene3_init :: proc(data: rawptr) {
	scene_data := (^Scene3_Data)(data)
	scene_data.state = false
	scene_data.min = {100, 30}
	scene_data.max = {500, 400}
}
scene3_update :: proc(data: rawptr) {
	scene_data := (^Scene3_Data)(data)

	if rl.IsKeyPressed(.ESCAPE) {
		scenes.pop_scene()
	}

	if rl.IsMouseButtonDown(.LEFT) {
		if scene_data.state {
			scene_data.min = rl.GetMousePosition()
		}
		else {
			scene_data.max = rl.GetMousePosition()
		}
	}

	if rl.IsMouseButtonReleased(.LEFT) {
		scene_data.state ~= true
	}
}
scene3_render :: proc(data: rawptr) {
	scene_data := (^Scene3_Data)(data)
	
	rl.ClearBackground(rl.WHITE)

	rmin := rl.Vector2 {min(scene_data.min.x, scene_data.max.x), min(scene_data.min.y, scene_data.max.y)}
	rmax := rl.Vector2 {max(scene_data.min.x, scene_data.max.x), max(scene_data.min.y, scene_data.max.y)}

	rl.DrawRectangleV(rmin, rmax - rmin, rl.GREEN)

	rl.DrawText("This is a scene management library demo.\nPress Esc to exit the scene\nHold LMB and drag to update the scene's state", 10, 10, 24, rl.GREEN)
}
scene3_cleanup :: proc(data: rawptr) {
	scene_data := (^Scene3_Data)(data)
	free(scene_data)
}
