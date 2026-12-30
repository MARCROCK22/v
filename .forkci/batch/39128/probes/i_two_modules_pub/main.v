import mid
import lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.f())
	println(mid.f())
	println(Mode.num())
}
