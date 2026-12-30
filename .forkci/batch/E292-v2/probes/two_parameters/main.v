import lib

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.f[Mode, lib.Mode]())
	println(lib.f[lib.Mode, Mode]())
}
