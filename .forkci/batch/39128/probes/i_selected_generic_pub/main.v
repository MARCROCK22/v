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
	println(mid.f('x'))
	println(Mode.num())
	println(lib.Mode.num())
}
