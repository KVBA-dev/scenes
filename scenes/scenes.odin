package scenes

import rl "vendor:raylib"

Scene :: struct {
	data: rawptr,
	init: proc(data: rawptr),
	update: proc(data: rawptr),
	render: proc(data: rawptr),
	cleanup: proc(data: rawptr),

	// internal flag
	is_closed: bool,
}

queued_scene: Scene = EMPTY

@(private)
dummy :: proc(data: rawptr) {}

EMPTY :: Scene {
	data = nil,
	init = dummy,
	update = dummy,
	render = dummy,
	cleanup = dummy,
}

SceneStack: [dynamic]Scene

init :: proc() {
	SceneStack = make([dynamic]Scene, 0, 32)
}

destroy :: proc() {
	for i in 1..=len(SceneStack) {
		idx := len(SceneStack) - i
		if SceneStack[idx].is_closed {
			SceneStack[idx].cleanup(SceneStack[idx].data)
		}
	}
	delete(SceneStack)
}

clear_stack :: proc() {
	for i in 0..<len(SceneStack) {
		SceneStack[i].is_closed = true
	}
}

with_data :: proc(scene: Scene, data: rawptr) -> Scene {
	sc := scene
	sc.data = data
	return sc
}

push_scene :: proc(scene: Scene) {
	queued_scene = scene
}

set_scene :: proc(scene: Scene) {
	clear_stack()
	push_scene(scene)
}

pop_scene :: proc() {
	SceneStack[len(SceneStack) - 1].is_closed = true
}

run :: proc(scene: Scene) {
	append(&SceneStack, scene)
	scene.init(scene.data)

	for {
		if len(SceneStack) == 0 {
			return
		}
		idx := len(SceneStack) - 1
		current_scene := SceneStack[idx]
		current_scene.update(current_scene.data)
		rl.BeginDrawing()
		current_scene.render(current_scene.data)
		rl.EndDrawing()

		if rl.WindowShouldClose() {
			clear_stack()
		}

		for i in 1..=len(SceneStack) {
			idx = len(SceneStack) - i
			if SceneStack[idx].is_closed {
				SceneStack[idx].cleanup(SceneStack[idx].data)
				unordered_remove(&SceneStack, idx)
			}
		}
		if queued_scene != EMPTY {
			append(&SceneStack, queued_scene)
			queued_scene.init(queued_scene.data)
			queued_scene = EMPTY
		}
	}
}
