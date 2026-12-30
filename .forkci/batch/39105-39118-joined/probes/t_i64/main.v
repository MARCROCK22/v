fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a_add0 = i64(4294967296)
const b_add0 = i64(-4294967000)
const c_add0 = a_add0 + b_add0
const a_sub1 = i64(5000000000)
const b_sub1 = i64(4999999000)
const c_sub1 = a_sub1 - b_sub1
const a_mul2 = i64(30)
const b_mul2 = i64(30)
const c_mul2 = a_mul2 * b_mul2
const a_div3 = i64(5000000000)
const b_div3 = i64(5000000)
const c_div3 = a_div3 / b_div3
const a_mod4 = i64(5000000000)
const b_mod4 = i64(7001)
const c_mod4 = a_mod4 % b_mod4
const a_shr5 = i64(5000000000)
const b_shr5 = int(23)
const c_shr5 = a_shr5 >> b_shr5
const a_ushr6 = i64(-1)
const b_ushr6 = int(50)
const c_ushr6 = a_ushr6 >>> b_ushr6

fn main() {
	mut x_add0 := i64(4294967296)
	mut y_add0 := i64(-4294967000)
	show('add0', [a_add0 + b_add0]u8{}.len, int(c_add0), int(x_add0 + y_add0))
	mut x_sub1 := i64(5000000000)
	mut y_sub1 := i64(4999999000)
	show('sub1', [a_sub1 - b_sub1]u8{}.len, int(c_sub1), int(x_sub1 - y_sub1))
	mut x_mul2 := i64(30)
	mut y_mul2 := i64(30)
	show('mul2', [a_mul2 * b_mul2]u8{}.len, int(c_mul2), int(x_mul2 * y_mul2))
	mut x_div3 := i64(5000000000)
	mut y_div3 := i64(5000000)
	show('div3', [a_div3 / b_div3]u8{}.len, int(c_div3), int(x_div3 / y_div3))
	mut x_mod4 := i64(5000000000)
	mut y_mod4 := i64(7001)
	show('mod4', [a_mod4 % b_mod4]u8{}.len, int(c_mod4), int(x_mod4 % y_mod4))
	mut x_shr5 := i64(5000000000)
	mut y_shr5 := int(23)
	show('shr5', [a_shr5 >> b_shr5]u8{}.len, int(c_shr5), int(x_shr5 >> y_shr5))
	mut x_ushr6 := i64(-1)
	mut y_ushr6 := int(50)
	show('ushr6', [a_ushr6 >>> b_ushr6]u8{}.len, int(c_ushr6), int(x_ushr6 >>> y_ushr6))
}
