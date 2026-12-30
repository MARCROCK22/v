import lib

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.Mode.num())
	println(Mode.num())
}
