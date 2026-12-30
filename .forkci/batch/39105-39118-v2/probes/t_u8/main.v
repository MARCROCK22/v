fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = u8(200)
const b_add0 = u8(200)
const c_add0 = a_add0 + b_add0
const a_add1 = u8(200)
const b_add1 = u8(100)
const c_add1 = a_add1 + b_add1
const a_sub2 = u8(200)
const b_sub2 = u8(150)
const c_sub2 = a_sub2 - b_sub2
const a_mul3 = u8(16)
const b_mul3 = u8(17)
const c_mul3 = a_mul3 * b_mul3
const a_mul4 = u8(200)
const b_mul4 = u8(200)
const c_mul4 = a_mul4 * b_mul4
const a_div5 = u8(200)
const b_div5 = u8(7)
const c_div5 = a_div5 / b_div5
const a_mod6 = u8(200)
const b_mod6 = u8(7)
const c_mod6 = a_mod6 % b_mod6
const a_and7 = u8(200)
const b_and7 = u8(100)
const c_and7 = a_and7 & b_and7
const a_or8 = u8(200)
const b_or8 = u8(100)
const c_or8 = a_or8 | b_or8
const a_xor9 = u8(200)
const b_xor9 = u8(100)
const c_xor9 = a_xor9 ^ b_xor9
const a_shl10 = u8(255)
const b_shl10 = int(4)
const c_shl10 = a_shl10 << b_shl10
const a_shr11 = u8(200)
const b_shr11 = int(3)
const c_shr11 = a_shr11 >> b_shr11
const a_ushr12 = u8(200)
const b_ushr12 = int(3)
const c_ushr12 = a_ushr12 >>> b_ushr12

fn main() {
	mut x_add0 := u8(200)
	mut y_add0 := u8(200)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_add1 := u8(200)
	mut y_add1 := u8(100)
	show('add1', [a_add1 + b_add1]u8{}.len, int(c_add1), int(x_add1 + y_add1))
	mut x_sub2 := u8(200)
	mut y_sub2 := u8(150)
	show('sub2', [a_sub2 - b_sub2]u8{}.len, int(c_sub2), int(x_sub2 - y_sub2))
	mut x_mul3 := u8(16)
	mut y_mul3 := u8(17)
	show('mul3', [a_mul3 * b_mul3]u8{}.len, int(c_mul3), int(x_mul3 * y_mul3))
	mut x_mul4 := u8(200)
	mut y_mul4 := u8(200)
	show('mul4', [a_mul4 * b_mul4]u8{}.len, int(c_mul4), int(x_mul4 * y_mul4))
	mut x_div5 := u8(200)
	mut y_div5 := u8(7)
	show('div5', [a_div5 / b_div5]u8{}.len, int(c_div5), int(x_div5 / y_div5))
	mut x_mod6 := u8(200)
	mut y_mod6 := u8(7)
	show('mod6', [a_mod6 % b_mod6]u8{}.len, int(c_mod6), int(x_mod6 % y_mod6))
	mut x_and7 := u8(200)
	mut y_and7 := u8(100)
	show('and7', [a_and7 & b_and7]u8{}.len, int(c_and7), int(x_and7 & y_and7))
	mut x_or8 := u8(200)
	mut y_or8 := u8(100)
	show('or8', [a_or8 | b_or8]u8{}.len, int(c_or8), int(x_or8 | y_or8))
	mut x_xor9 := u8(200)
	mut y_xor9 := u8(100)
	show('xor9', [a_xor9 ^ b_xor9]u8{}.len, int(c_xor9), int(x_xor9 ^ y_xor9))
	mut x_shl10 := u8(255)
	mut y_shl10 := int(4)
	show('shl10', [a_shl10 << b_shl10]u8{}.len, int(c_shl10), int(x_shl10 << y_shl10))
	mut x_shr11 := u8(200)
	mut y_shr11 := int(3)
	show('shr11', [a_shr11 >> b_shr11]u8{}.len, int(c_shr11), int(x_shr11 >> y_shr11))
	mut x_ushr12 := u8(200)
	mut y_ushr12 := int(3)
	show('ushr12', [a_ushr12 >>> b_ushr12]u8{}.len, int(c_ushr12), int(x_ushr12 >>> y_ushr12))
}
