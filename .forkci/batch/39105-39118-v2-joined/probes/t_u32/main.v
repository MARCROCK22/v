fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = u32(4294967295)
const b_add0 = u32(101)
const c_add0 = a_add0 + b_add0
const a_sub1 = u32(4294967295)
const b_sub1 = u32(4294967290)
const c_sub1 = a_sub1 - b_sub1
const a_mul2 = u32(65536)
const b_mul2 = u32(65537)
const c_mul2 = a_mul2 * b_mul2
const a_div3 = u32(4000000000)
const b_div3 = u32(4000000)
const c_div3 = a_div3 / b_div3
const a_mod4 = u32(4000000000)
const b_mod4 = u32(7001)
const c_mod4 = a_mod4 % b_mod4
const a_shr5 = u32(4000000000)
const b_shr5 = int(20)
const c_shr5 = a_shr5 >> b_shr5
const a_ushr6 = u32(4000000000)
const b_ushr6 = int(20)
const c_ushr6 = a_ushr6 >>> b_ushr6
const a_shl7 = u32(268435457)
const b_shl7 = int(4)
const c_shl7 = a_shl7 << b_shl7

fn main() {
	mut x_add0 := u32(4294967295)
	mut y_add0 := u32(101)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_sub1 := u32(4294967295)
	mut y_sub1 := u32(4294967290)
	show('sub1', [a_sub1 - b_sub1]u8{}.len, int(c_sub1), int(x_sub1 - y_sub1))
	mut x_mul2 := u32(65536)
	mut y_mul2 := u32(65537)
	show('mul2', [a_mul2 * b_mul2]u8{}.len, int(c_mul2), int(x_mul2 * y_mul2))
	mut x_div3 := u32(4000000000)
	mut y_div3 := u32(4000000)
	show('div3', [a_div3 / b_div3]u8{}.len, int(c_div3), int(x_div3 / y_div3))
	mut x_mod4 := u32(4000000000)
	mut y_mod4 := u32(7001)
	show('mod4', [a_mod4 % b_mod4]u8{}.len, int(c_mod4), int(x_mod4 % y_mod4))
	mut x_shr5 := u32(4000000000)
	mut y_shr5 := int(20)
	show('shr5', [a_shr5 >> b_shr5]u8{}.len, int(c_shr5), int(x_shr5 >> y_shr5))
	mut x_ushr6 := u32(4000000000)
	mut y_ushr6 := int(20)
	show('ushr6', [a_ushr6 >>> b_ushr6]u8{}.len, int(c_ushr6), int(x_ushr6 >>> y_ushr6))
	mut x_shl7 := u32(268435457)
	mut y_shl7 := int(4)
	show('shl7', [a_shl7 << b_shl7]u8{}.len, int(c_shl7), int(x_shl7 << y_shl7))
}
