import lib

enum Mode {
	y
	on
}

fn main() {
	println('${lib.a()} ${lib.b()} ${int(lib.c())} ${lib.Box{}.n} ${int(lib.Box{}.m)}')
}
