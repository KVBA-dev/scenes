package main

import rl "vendor:raylib"
import "scenes"

Scene2_Data :: struct {
	angle: f32,
}

SCENE_2 :: scenes.Scene {
	init = scene2_init,
	update = scene2_update,
	render = scene2_render,
	cleanup = scene2_cleanup,
}

scene2_init :: proc(data: rawptr) {
	scene_data := (^Scene2_Data)(data)
	scene_data.angle = 120
}
scene2_update :: proc(data: rawptr) {
	scene_data := (^Scene2_Data)(data)

	if rl.IsKeyPressed(.ESCAPE) {
		scenes.pop_scene()
	}

	if rl.IsKeyPressed(.S) {
		scenes.set_scene(scenes.with_data(SCENE_1, new(Scene1_Data)))
	}

	if rl.IsMouseButtonDown(.LEFT) {
		scene_data.angle = rl.GetMousePosition().y * 360 / f32(rl.GetScreenHeight())
	}

}
scene2_render :: proc(data: rawptr) {
	scene_data := (^Scene2_Data)(data)
	
	rl.ClearBackground(rl.BLUE)
	rl.DrawCircleSector({770, 450}, 300, 0, scene_data.angle, 180, rl.WHITE)

	rl.DrawText("This is a scene management library demo.\nPress Esc to quit\nHold LMB and drag to update the scene's state\nPress S to switch scene\n", 10, 10, 24, rl.WHITE)
}
scene2_cleanup :: proc(data: rawptr) {
	scene_data := (^Scene2_Data)(data)
	free(scene_data)
}
