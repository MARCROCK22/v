import lib
import value

enum Mode {
	y
	on
}

fn main() {
	assert value.Mode.on == .on
	b := []lib.Box{len: 1}
	println('${b[0].m} ${b[0].n}')
}
