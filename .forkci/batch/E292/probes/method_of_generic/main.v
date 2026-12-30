import lib

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.Box[Mode]{}.num())
	println(lib.Box[lib.Mode]{}.num())
}
