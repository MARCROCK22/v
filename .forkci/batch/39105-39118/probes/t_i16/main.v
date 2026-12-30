fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = i16(-20000)
const b_add0 = i16(-20000)
const c_add0 = a_add0 + b_add0
const a_sub1 = i16(-30000)
const b_sub1 = i16(30000)
const c_sub1 = a_sub1 - b_sub1
const a_mul2 = i16(300)
const b_mul2 = i16(300)
const c_mul2 = a_mul2 * b_mul2
const a_div3 = i16(-30000)
const b_div3 = i16(-7)
const c_div3 = a_div3 / b_div3
const a_shl4 = i16(3)
const b_shl4 = int(13)
const c_shl4 = a_shl4 << b_shl4
const a_ushr5 = i16(-1)
const b_ushr5 = int(3)
const c_ushr5 = a_ushr5 >>> b_ushr5
const a_shr6 = i16(30000)
const b_shr6 = int(2)
const c_shr6 = a_shr6 >> b_shr6

fn main() {
	mut x_add0 := i16(-20000)
	mut y_add0 := i16(-20000)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_sub1 := i16(-30000)
	mut y_sub1 := i16(30000)
	show('sub1', [a_sub1 - b_sub1]u8{}.len, int(c_sub1), int(x_sub1 - y_sub1))
	mut x_mul2 := i16(300)
	mut y_mul2 := i16(300)
	show('mul2', [a_mul2 * b_mul2]u8{}.len, int(c_mul2), int(x_mul2 * y_mul2))
	mut x_div3 := i16(-30000)
	mut y_div3 := i16(-7)
	show('div3', [a_div3 / b_div3]u8{}.len, int(c_div3), int(x_div3 / y_div3))
	mut x_shl4 := i16(3)
	mut y_shl4 := int(13)
	show('shl4', [a_shl4 << b_shl4]u8{}.len, int(c_shl4), int(x_shl4 << y_shl4))
	mut x_ushr5 := i16(-1)
	mut y_ushr5 := int(3)
	show('ushr5', [a_ushr5 >>> b_ushr5]u8{}.len, int(c_ushr5), int(x_ushr5 >>> y_ushr5))
	mut x_shr6 := i16(30000)
	mut y_shr6 := int(2)
	show('shr6', [a_shr6 >> b_shr6]u8{}.len, int(c_shr6), int(x_shr6 >> y_shr6))
}
