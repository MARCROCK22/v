import lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

pub fn Mode.find(n string) string {
	return n
}

pub fn Mode.make() bool {
	return true
}

pub fn Mode.cfg(n int) int {
	return n
}

fn main() {
	println(lib.f())
	println(Mode.num())
}
