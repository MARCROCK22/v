import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.f(Mode.y))
	println(lib.f(Mode.on))
}
