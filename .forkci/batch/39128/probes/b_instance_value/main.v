import lib

enum Mode {
	y
	on
}

fn (m Mode) label() string {
	return 'main ${int(m)}'
}

fn main() {
	println(lib.f())
	println(Mode.on.label())
}
