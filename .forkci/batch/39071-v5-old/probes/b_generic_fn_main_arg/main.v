import lib

enum Mode {
	y
	on
}

fn main() {
	lib.show(Mode.on)
	lib.show(lib.Mode.on)
	println(lib.num[Mode](Mode.on))
}
