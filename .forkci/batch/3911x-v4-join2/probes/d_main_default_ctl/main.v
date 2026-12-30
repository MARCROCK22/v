import lib

enum Mode {
	y
	on
}

struct Own {
	n int  = int(Mode.on)
	m Mode = Mode.on
}

fn main() {
	b := Own{}
	println('${b.n} ${b.m} ${lib.Box{}.n}')
}
