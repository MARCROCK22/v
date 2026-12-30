fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const e = d * 2
const d = int(c) + int(b)
const c = b + b
const b = a + a
const a = u8(200)

fn main() {
	show('e', [e]u8{}.len, e, 352)
}
