import lib

enum Mode {
	y
	on
}

fn Mode.other() int {
	return 2
}

fn main() {
	println(lib.f())
	println(Mode.other())
}
