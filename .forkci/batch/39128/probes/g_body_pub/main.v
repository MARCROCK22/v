import lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.f(7))
	println(lib.f('s'))
	println(Mode.num())
}
