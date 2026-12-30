import lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.Box[string]{}.num())
	println(Mode.num())
}
