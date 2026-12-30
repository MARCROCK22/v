const a = u8(200)
const wide = u16(65200)
const five = int(5)
const ten = 10
const three = u8(3)

fn show(name string, length int, constant int, function int) {
	if length == constant && length == function {
		println('${name}: ${length}')
	} else {
		println('${name}: length ${length}, constant ${constant}, function ${function}')
	}
}

const k0 = (a + 300) + wide

fn f0() int {
	return int((a + 300) + wide)
}

const k1 = wide + (a + 300)

fn f1() int {
	return int(wide + (a + 300))
}

const k2 = (u8(200) + 300) + u16(65200)

fn f2() int {
	return int((u8(200) + 300) + u16(65200))
}

const k3 = u8(253) + five

fn f3() int {
	return int(u8(253) + five)
}

const k4 = u8(253) + int(5)

fn f4() int {
	return int(u8(253) + int(5))
}

const k5 = u8(253) + five * int(1)

fn f5() int {
	return int(u8(253) + five * int(1))
}

const k6 = (u8(5) + -ten) + 30

fn f6() int {
	return int((u8(5) + -ten) + 30)
}

const k7 = u8(250) + (1 << u8(3))

fn f7() int {
	return int(u8(250) + (1 << u8(3)))
}

const k8 = u8(250) + (1 << three)

fn f8() int {
	return int(u8(250) + (1 << three))
}

const k9 = u8(90) - `A` + 1

fn f9() int {
	return int(u8(90) - `A` + 1)
}

fn main() {
	show('named and large literal, then u16', [k0]u8{}.len, int(k0), f0())
	show('u16, then named and large literal', [k1]u8{}.len, int(k1), f1())
	show('cast and large literal, then u16', [k2]u8{}.len, int(k2), f2())
	show('named int with a cast', [k3]u8{}.len, int(k3), f3())
	show('int cast', [k4]u8{}.len, int(k4), f4())
	show('named int cast twice', [k5]u8{}.len, int(k5), f5())
	show('negative named int', [k6]u8{}.len, int(k6), f6())
	show('shift with a cast in the count', [k7]u8{}.len, int(k7), f7())
	show('shift with a named count', [k8]u8{}.len, int(k8), f8())
	show('character', [k9]u8{}.len, int(k9), f9())
}
