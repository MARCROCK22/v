fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a = u8(200)
const b = a + a
const c = b + b
const d = int(c) + int(b)
const e = d * 2

fn main() {
	show('b', [b]u8{}.len, int(b), 144)
	show('c', [c]u8{}.len, int(c), 32)
	show('d', [d]u8{}.len, d, 176)
	show('e', [e]u8{}.len, e, 352)
}
