fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

type Byte = u8
type Tiny = Byte

const a = Byte(200)
const b = Tiny(100)
const c = a + a
const d = b + b + b
const e = int(Byte(300 - 1)) + 1

fn main() {
	mut x := Byte(200)
	mut y := Tiny(100)
	show('alias', [c]u8{}.len, int(c), int(x + x))
	show('alias_of_alias', [d]u8{}.len, int(d), int(y + y + y))
	show('cast', [e]u8{}.len, e, 44)
}
