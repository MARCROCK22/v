import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.f())
	if Mode.y == .on {
		println('?')
	}
}
