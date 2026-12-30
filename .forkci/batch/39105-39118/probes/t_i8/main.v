fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = i8(-100)
const b_add0 = i8(-100)
const c_add0 = a_add0 + b_add0
const a_sub1 = i8(-100)
const b_sub1 = i8(100)
const c_sub1 = a_sub1 - b_sub1
const a_mul2 = i8(100)
const b_mul2 = i8(3)
const c_mul2 = a_mul2 * b_mul2
const a_div3 = i8(-100)
const b_div3 = i8(-7)
const c_div3 = a_div3 / b_div3
const a_mod4 = i8(100)
const b_mod4 = i8(7)
const c_mod4 = a_mod4 % b_mod4
const a_and5 = i8(-100)
const b_and5 = i8(100)
const c_and5 = a_and5 & b_and5
const a_or6 = i8(64)
const b_or6 = i8(3)
const c_or6 = a_or6 | b_or6
const a_xor7 = i8(100)
const b_xor7 = i8(3)
const c_xor7 = a_xor7 ^ b_xor7
const a_shl8 = i8(3)
const b_shl8 = int(5)
const c_shl8 = a_shl8 << b_shl8
const a_shr9 = i8(100)
const b_shr9 = int(3)
const c_shr9 = a_shr9 >> b_shr9
const a_ushr10 = i8(-100)
const b_ushr10 = int(1)
const c_ushr10 = a_ushr10 >>> b_ushr10
const a_ushr11 = i8(-1)
const b_ushr11 = int(4)
const c_ushr11 = a_ushr11 >>> b_ushr11

fn main() {
	mut x_add0 := i8(-100)
	mut y_add0 := i8(-100)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_sub1 := i8(-100)
	mut y_sub1 := i8(100)
	show('sub1', [a_sub1 - b_sub1]u8{}.len, int(c_sub1), int(x_sub1 - y_sub1))
	mut x_mul2 := i8(100)
	mut y_mul2 := i8(3)
	show('mul2', [a_mul2 * b_mul2]u8{}.len, int(c_mul2), int(x_mul2 * y_mul2))
	mut x_div3 := i8(-100)
	mut y_div3 := i8(-7)
	show('div3', [a_div3 / b_div3]u8{}.len, int(c_div3), int(x_div3 / y_div3))
	mut x_mod4 := i8(100)
	mut y_mod4 := i8(7)
	show('mod4', [a_mod4 % b_mod4]u8{}.len, int(c_mod4), int(x_mod4 % y_mod4))
	mut x_and5 := i8(-100)
	mut y_and5 := i8(100)
	show('and5', [a_and5 & b_and5]u8{}.len, int(c_and5), int(x_and5 & y_and5))
	mut x_or6 := i8(64)
	mut y_or6 := i8(3)
	show('or6', [a_or6 | b_or6]u8{}.len, int(c_or6), int(x_or6 | y_or6))
	mut x_xor7 := i8(100)
	mut y_xor7 := i8(3)
	show('xor7', [a_xor7 ^ b_xor7]u8{}.len, int(c_xor7), int(x_xor7 ^ y_xor7))
	mut x_shl8 := i8(3)
	mut y_shl8 := int(5)
	show('shl8', [a_shl8 << b_shl8]u8{}.len, int(c_shl8), int(x_shl8 << y_shl8))
	mut x_shr9 := i8(100)
	mut y_shr9 := int(3)
	show('shr9', [a_shr9 >> b_shr9]u8{}.len, int(c_shr9), int(x_shr9 >> y_shr9))
	mut x_ushr10 := i8(-100)
	mut y_ushr10 := int(1)
	show('ushr10', [a_ushr10 >>> b_ushr10]u8{}.len, int(c_ushr10), int(x_ushr10 >>> y_ushr10))
	mut x_ushr11 := i8(-1)
	mut y_ushr11 := int(4)
	show('ushr11', [a_ushr11 >>> b_ushr11]u8{}.len, int(c_ushr11), int(x_ushr11 >>> y_ushr11))
}
