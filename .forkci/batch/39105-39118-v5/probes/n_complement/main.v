fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const b = u8(100)
const c = ~b
const d = int(~b) + 1

fn main() {
	mut x := u8(100)
	show('complement', [c]u8{}.len, int(c), int(~x))
	show('cast', [d]u8{}.len, d, int(~x) + 1)
}
