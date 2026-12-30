import lib

enum Mode {
	y
	on
}

fn Mode.add(n int) int {
	return n + 1
}

fn main() {
	println(lib.f[Mode]())
	println(lib.f[lib.Mode]())
}
