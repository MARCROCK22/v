import lib
import other

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn main() {
	println(lib.f[Mode]())
	println(lib.f[lib.Mode]())
	println(lib.f[other.Mode]())
}
