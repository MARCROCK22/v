fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a = u8(250)
const s = sizeof(int) * 2
const t = a + u8(sizeof(int))

fn main() {
	mut x := u8(250)
	show('sizeof', [s]u8{}.len, int(s), 16)
	show('sum', [t]u8{}.len, int(t), int(x + u8(sizeof(int))))
}
