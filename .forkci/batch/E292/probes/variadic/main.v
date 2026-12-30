import lib

enum Mode {
	y
	on
}

fn Mode.count(list ...int) int {
	return list.len
}

fn main() {
	println(lib.f[Mode]())
}
