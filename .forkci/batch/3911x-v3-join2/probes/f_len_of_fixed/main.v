import lib

enum Mode {
	y
	on
}

fn main() {
	b := [][2]lib.Box{len: 1}
	println('${b[0][1].m} ${b[0][1].n}')
}
