import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.Box{}.n)
	l := []lib.Box{len: 1}
	println(l[0].m)
	println(lib.f())
}
