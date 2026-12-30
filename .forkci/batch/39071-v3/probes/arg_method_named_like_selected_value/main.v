import lib
import value

enum Mode {
	y
	on
}

fn (m Mode) label() string {
	return 'L' + m.str()
}

fn main() {
	println(lib.show(Mode.on))
	println(lib.keep(value.Mode.label))
}
