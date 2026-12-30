import lib

enum Mode {
	y
	on
}

struct Own {
	n int      = int(lib.Mode.on)
	m lib.Mode = lib.Mode.on
}

fn main() {
	b := Own{}
	println('${b.n} ${b.m}')
}
