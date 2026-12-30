import lib

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn main() {
	a := lib.Mode.num
	b := Mode.num
	println(a())
	println(b())
}
