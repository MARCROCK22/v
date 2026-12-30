fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const r = `a`
const s = r + 1
const u = u8(`z`) + u8(`z`)

fn main() {
	mut x := `a`
	mut y := u8(`z`)
	show('rune', [s]u8{}.len, int(s), int(x + 1))
	show('byte', [u]u8{}.len, int(u), int(y + y))
}
