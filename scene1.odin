package main

import rl "vendor:raylib"
import "scenes"

Scene1_Data :: struct {
	pos: f32,
}

SCENE_1 :: scenes.Scene {
	init = scene1_init,
	update = scene1_update,
	render = scene1_render,
	cleanup = scene1_cleanup,
}

scene1_init :: proc(data: rawptr) {
	scene_data := (^Scene1_Data)(data)
	scene_data.pos = 30
}

scene1_update :: proc(data: rawptr) {
	scene_data := (^Scene1_Data)(data)

	if rl.IsKeyPressed(.ESCAPE) {
		scenes.pop_scene()
	}

	if rl.IsKeyPressed(.S) {
		scenes.set_scene(scenes.with_data(SCENE_2, new(Scene2_Data)))
	}

	if rl.IsKeyPressed(.P) {
		scenes.push_scene(scenes.with_data(SCENE_3, new(Scene3_Data)))
	}

	if rl.IsMouseButtonDown(.LEFT) {
		scene_data.pos = rl.GetMousePosition().x
	}

}

scene1_render :: proc(data: rawptr) {
	scene_data := (^Scene1_Data)(data)
	
	rl.ClearBackground(rl.WHITE)
	rl.DrawRectangleRec({0, 400, scene_data.pos, 100}, rl.RED)

	rl.DrawText("This is a scene management library demo.\nPress Esc to quit\nHold LMB and drag to update the scene's state\nPress S to switch scene\nPress P to push scene", 10, 10, 24, rl.RED)
}

scene1_cleanup :: proc(data: rawptr) {
	scene_data := (^Scene1_Data)(data)
	free(scene_data)
}
