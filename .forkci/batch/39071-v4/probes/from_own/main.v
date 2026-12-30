import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.f(Mode.y))
	println(lib.g[Mode](1) or { Mode.y })
}
