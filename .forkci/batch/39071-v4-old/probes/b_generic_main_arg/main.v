import lib

enum Mode {
	y
	on
}

fn main() {
	b := lib.Box[Mode]{
		v: Mode.on
	}
	println('${b.n} ${b.m} ${b.v} ${int(b.v)}')
}
