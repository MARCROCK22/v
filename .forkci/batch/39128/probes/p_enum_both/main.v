import lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.f[Mode]())
	println(lib.f[lib.Mode]())
	println(lib.f[Mode]())
}
