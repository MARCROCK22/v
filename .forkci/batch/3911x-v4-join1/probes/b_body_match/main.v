import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.f(lib.Mode.on))
	println(lib.g(lib.Mode.on))
}
