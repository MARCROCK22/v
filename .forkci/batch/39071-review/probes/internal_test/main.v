import lib

enum Mode {
	y
	on
}

fn main() {
	println(int(Mode.on) + lib.f())
}
