module main

import other

enum Color {
	red
	green
}

fn color(limit int) Color {
	return unsafe { Color(limit) }
}

fn main() {
	println(color(1))
	println(other.get())
}
