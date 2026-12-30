import lib

enum Mode {
	y
	on
}

fn main() {
	b := lib.Box{}
	println('${b.n} ${b.f()}')
}
