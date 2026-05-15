package main

import rl "vendor:raylib"
import "scenes"

main :: proc() {
	rl.SetTraceLogLevel(.WARNING)
	rl.InitWindow(1440, 900, "scene-manager")
	defer rl.CloseWindow()

	rl.SetExitKey(nil)

	scenes.init()
	defer scenes.destroy()

	scenes.run(scenes.with_data(SCENE_1, new(Scene1_Data)))
}
