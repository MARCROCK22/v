import lib

enum Mode {
	y
	on
}

fn main() {
	b := [2]lib.Box{}
	println('${b[1].m} ${b[1].n}')
}
