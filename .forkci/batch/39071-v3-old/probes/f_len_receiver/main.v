import lib
import value

enum Color {
	x
	y
	red
}

fn main() {
	assert value.Color.red == .red
	b := []lib.Box{len: 1}
	println(b[0].c)
}
