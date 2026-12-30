fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = u16(40000)
const b_add0 = u16(40000)
const c_add0 = a_add0 + b_add0
const a_sub1 = u16(60000)
const b_sub1 = u16(500)
const c_sub1 = a_sub1 - b_sub1
const a_mul2 = u16(300)
const b_mul2 = u16(300)
const c_mul2 = a_mul2 * b_mul2
const a_div3 = u16(60000)
const b_div3 = u16(7)
const c_div3 = a_div3 / b_div3
const a_mod4 = u16(60000)
const b_mod4 = u16(7)
const c_mod4 = a_mod4 % b_mod4
const a_shl5 = u16(65535)
const b_shl5 = int(4)
const c_shl5 = a_shl5 << b_shl5
const a_shr6 = u16(40000)
const b_shr6 = int(3)
const c_shr6 = a_shr6 >> b_shr6
const a_xor7 = u16(65535)
const b_xor7 = u16(3)
const c_xor7 = a_xor7 ^ b_xor7

fn main() {
	mut x_add0 := u16(40000)
	mut y_add0 := u16(40000)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_sub1 := u16(60000)
	mut y_sub1 := u16(500)
	show('sub1', [a_sub1 - b_sub1]u8{}.len, int(c_sub1), int(x_sub1 - y_sub1))
	mut x_mul2 := u16(300)
	mut y_mul2 := u16(300)
	show('mul2', [a_mul2 * b_mul2]u8{}.len, int(c_mul2), int(x_mul2 * y_mul2))
	mut x_div3 := u16(60000)
	mut y_div3 := u16(7)
	show('div3', [a_div3 / b_div3]u8{}.len, int(c_div3), int(x_div3 / y_div3))
	mut x_mod4 := u16(60000)
	mut y_mod4 := u16(7)
	show('mod4', [a_mod4 % b_mod4]u8{}.len, int(c_mod4), int(x_mod4 % y_mod4))
	mut x_shl5 := u16(65535)
	mut y_shl5 := int(4)
	show('shl5', [a_shl5 << b_shl5]u8{}.len, int(c_shl5), int(x_shl5 << y_shl5))
	mut x_shr6 := u16(40000)
	mut y_shr6 := int(3)
	show('shr6', [a_shr6 >> b_shr6]u8{}.len, int(c_shr6), int(x_shr6 >> y_shr6))
	mut x_xor7 := u16(65535)
	mut y_xor7 := u16(3)
	show('xor7', [a_xor7 ^ b_xor7]u8{}.len, int(c_xor7), int(x_xor7 ^ y_xor7))
}
