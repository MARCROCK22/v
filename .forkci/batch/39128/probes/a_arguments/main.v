import lib

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn Mode.find(n string) string {
	return n
}

fn Mode.make() bool {
	return true
}

fn Mode.cfg(n int) int {
	return n
}

fn main() {
	println(lib.f())
	println(Mode.num())
}
