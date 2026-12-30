import lib

enum Mode {
	y
	on
}

fn main() {
	b := []lib.Box[int]{len: 1}
	println('${b[0].m} ${b[0].n}')
}
