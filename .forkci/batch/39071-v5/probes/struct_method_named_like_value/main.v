import lib

struct Mode {
	n int
}

fn (m Mode) label() string {
	return 'L${m.n}'
}

fn main() {
	m := Mode{
		n: 3
	}
	println(m.label())
	println(lib.first())
}
