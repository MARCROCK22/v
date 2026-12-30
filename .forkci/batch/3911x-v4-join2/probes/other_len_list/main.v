import lib

enum Mode {
	y
	on
}

fn main() {
	l := []lib.Box{len: 2}
	println('${l[0].n} ${l[1].n}')
}
