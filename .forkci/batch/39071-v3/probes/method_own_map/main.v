import lib

enum Mode {
	y
	on
}

fn (m Mode) label() string {
	return 'main ${m}'
}

fn (m Mode) next(n int) int {
	return int(m) + n
}

fn main() {
	println(lib.f([Mode.y, Mode.on]))
}
