type Small = u8

const a = u8(200)
const low = i8(-128)
const minus = i8(-1)

fn show(name string, length int, constant int, function int) {
	if length == constant && length == function {
		println('${name}: ${length}')
	} else {
		println('${name}: length ${length}, constant ${constant}, function ${function}')
	}
}

const k0 = int(low / minus) + 200

fn f0() int {
	return int(int(low / minus) + 200)
}

const k1 = int(u8(3) ** 6) + 1

fn f1() int {
	return int(int(u8(3) ** 6) + 1)
}

const k2 = 2 ** 9

fn f2() int {
	return int(2 ** 9)
}

const k3 = i8(-16) >>> 2

fn f3() int {
	return int(i8(-16) >>> 2)
}

const k4 = Small(200) + Small(100)

fn f4() int {
	return int(Small(200) + Small(100))
}

const k5 = (u32(4294967295) + u32(11)) + 0

fn f5() int {
	return int((u32(4294967295) + u32(11)) + 0)
}

const k6 = u32(4000000000) / 1000000000

fn f6() int {
	return int(u32(4000000000) / 1000000000)
}

const k7 = int(i32(2147483647) + i32(1)) / -1073741824

fn f7() int {
	return int(int(i32(2147483647) + i32(1)) / -1073741824)
}

const k8 = u64(9000000000) / 3000000000

fn f8() int {
	return int(u64(9000000000) / 3000000000)
}

const k9 = u64(4294967295) >> 28

fn f9() int {
	return int(u64(4294967295) >> 28)
}

const k10 = `z` - `a` + 1

fn f10() int {
	return int(`z` - `a` + 1)
}

const k11 = sizeof(u64) * 3 - 1

fn f11() int {
	return int(sizeof(u64) * 3 - 1)
}

const k12 = (a & 15) + (a | 1) + (a ^ 255)

fn f12() int {
	return int((a & 15) + (a | 1) + (a ^ 255))
}

fn main() {
	show('quotient', [k0]u8{}.len, int(k0), f0())
	show('power', [k1]u8{}.len, int(k1), f1())
	show('power of a literal', [k2]u8{}.len, int(k2), f2())
	show('logical shift', [k3]u8{}.len, int(k3), f3())
	show('alias', [k4]u8{}.len, int(k4), f4())
	show('u32', [k5]u8{}.len, int(k5), f5())
	show('u32 literal over 31 bits', [k6]u8{}.len, int(k6), f6())
	show('i32', [k7]u8{}.len, int(k7), f7())
	show('u64', [k8]u8{}.len, int(k8), f8())
	show('u64 of 32 ones', [k9]u8{}.len, int(k9), f9())
	show('letters', [k10]u8{}.len, int(k10), f10())
	show('sizes', [k11]u8{}.len, int(k11), f11())
	show('comparison free', [k12]u8{}.len, int(k12), f12())
}
