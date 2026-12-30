import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.b() == lib.Mode.on)
	println(lib.b())
}
