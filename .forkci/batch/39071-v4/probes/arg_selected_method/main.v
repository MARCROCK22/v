import lib
import value

enum Mode {
	y
	on
}

fn (m Mode) num() int {
	return 10 + int(m)
}

fn main() {
	println(lib.f(Mode.y))
	println(lib.f(Mode.on))
	println(int(lib.keep(value.Mode.on)))
}
