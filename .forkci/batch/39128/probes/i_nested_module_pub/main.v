import a.b.lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.f())
	println(Mode.num())
}
