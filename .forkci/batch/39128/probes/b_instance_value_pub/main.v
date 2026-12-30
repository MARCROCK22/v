import lib

enum Mode {
	y
	on
}

pub fn (m Mode) label() string {
	return 'main ${int(m)}'
}

fn main() {
	println(lib.f())
	println(Mode.on.label())
}
