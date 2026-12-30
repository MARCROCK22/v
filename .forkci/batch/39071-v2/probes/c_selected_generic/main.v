import lib

enum Mode {
	y
	on
}

fn main() {
	b := lib.Box[int]{}
	println('${b.n} ${b.m}')
}
