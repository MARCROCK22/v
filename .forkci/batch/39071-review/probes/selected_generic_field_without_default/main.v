import lib
import value

enum Mode {
	y
	on
}

fn main() {
	b := lib.Box[int]{ m: value.Mode.on }
	println(b.m)
}
