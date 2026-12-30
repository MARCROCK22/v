fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = u64(18446744073709551615)
const b_add0 = u64(101)
const c_add0 = a_add0 + b_add0
const a_div1 = u64(10000000000000000000)
const b_div1 = u64(10000000000000000)
const c_div1 = a_div1 / b_div1
const a_mod2 = u64(10000000000000000000)
const b_mod2 = u64(7001)
const c_mod2 = a_mod2 % b_mod2
const a_shr3 = u64(10000000000000000000)
const b_shr3 = int(50)
const c_shr3 = a_shr3 >> b_shr3
const a_sub4 = u64(5)
const b_sub4 = u64(18446744073709551600)
const c_sub4 = a_sub4 - b_sub4
const a_sub5 = u64(18446744073709551615)
const b_sub5 = u64(18446744073709551600)
const c_sub5 = a_sub5 - b_sub5

fn main() {
	mut x_add0 := u64(18446744073709551615)
	mut y_add0 := u64(101)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_div1 := u64(10000000000000000000)
	mut y_div1 := u64(10000000000000000)
	show('div1', [a_div1 / b_div1]u8{}.len, int(c_div1), int(x_div1 / y_div1))
	mut x_mod2 := u64(10000000000000000000)
	mut y_mod2 := u64(7001)
	show('mod2', [a_mod2 % b_mod2]u8{}.len, int(c_mod2), int(x_mod2 % y_mod2))
	mut x_shr3 := u64(10000000000000000000)
	mut y_shr3 := int(50)
	show('shr3', [a_shr3 >> b_shr3]u8{}.len, int(c_shr3), int(x_shr3 >> y_shr3))
	mut x_sub4 := u64(5)
	mut y_sub4 := u64(18446744073709551600)
	show('sub4', [a_sub4 - b_sub4]u8{}.len, int(c_sub4), int(x_sub4 - y_sub4))
	mut x_sub5 := u64(18446744073709551615)
	mut y_sub5 := u64(18446744073709551600)
	show('sub5', [a_sub5 - b_sub5]u8{}.len, int(c_sub5), int(x_sub5 - y_sub5))
}
