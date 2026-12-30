import lib

enum Mode {
	y
	on
}

fn Mode.num() int {
	return 1
}

fn f[T]() int {
	return T.num()
}

fn main() {
	println(f[Mode]())
	println(f[lib.Mode]())
}
