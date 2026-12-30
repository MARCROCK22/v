module main

const size = 5
const low = -5
const i8v = i8(-5)
const i16v = i16(300)
const i32v = i32(-70000)
const intv = int(7)
const i64v = i64(5000000000)
const i64s = i64(5)
const u8v = u8(5)
const u16v = u16(65535)
const u32v = u32(4000000000)
const u64v = u64(0xffffffffffffffff)
const u64s = u64(6)
const usz = usize(9)
const isz = isize(-9)
const fl = f64(5)
const half = f64(size) / 2
const quad = doubled * 2
const doubled = size * 2
const diff = size - 7
const neg = -size
const inv = ~size
const shl = size << 3
const masked = size & 4
const cube = size ** 3
const rest = size % 3
const large = doubled > 9
const listed = size in [1, 5]
const sum3 = u8v + 1
const same = u8v
const nested = i64(u8v)
const ratio = 1.5
const triple = ratio * 2

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if u8v + 1 == 6 {
		c0 = true
	}
	check('u8v + 1 == 6', c0, u8v + 1 == 6)
	check('u8v + 1 == 6', c0, true)
	mut c1 := false
	$if u8v * 2 == 10 {
		c1 = true
	}
	check('u8v * 2 == 10', c1, u8v * 2 == 10)
	check('u8v * 2 == 10', c1, true)
	mut c2 := false
	$if u8v / 2 == 2 {
		c2 = true
	}
	check('u8v / 2 == 2', c2, u8v / 2 == 2)
	check('u8v / 2 == 2', c2, true)
	mut c3 := false
	$if u8v % 3 == 2 {
		c3 = true
	}
	check('u8v % 3 == 2', c3, u8v % 3 == 2)
	check('u8v % 3 == 2', c3, true)
	mut c4 := false
	$if u8v - 1 == 4 {
		c4 = true
	}
	check('u8v - 1 == 4', c4, u8v - 1 == 4)
	check('u8v - 1 == 4', c4, true)
	mut c5 := false
	$if i8v + 1 == -4 {
		c5 = true
	}
	check('i8v + 1 == -4', c5, i8v + 1 == -4)
	check('i8v + 1 == -4', c5, true)
	mut c6 := false
	$if i8v / 2 == -2 {
		c6 = true
	}
	check('i8v / 2 == -2', c6, i8v / 2 == -2)
	check('i8v / 2 == -2', c6, true)
	mut c7 := false
	$if i8v % 3 == -2 {
		c7 = true
	}
	check('i8v % 3 == -2', c7, i8v % 3 == -2)
	check('i8v % 3 == -2', c7, true)
	mut c8 := false
	$if i16v * 100 == 30000 {
		c8 = true
	}
	check('i16v * 100 == 30000', c8, i16v * 100 == 30000)
	check('i16v * 100 == 30000', c8, true)
	mut c9 := false
	$if i64s * 3 == 15 {
		c9 = true
	}
	check('i64s * 3 == 15', c9, i64s * 3 == 15)
	check('i64s * 3 == 15', c9, true)
	mut c10 := false
	$if u64s - 1 == 5 {
		c10 = true
	}
	check('u64s - 1 == 5', c10, u64s - 1 == 5)
	check('u64s - 1 == 5', c10, true)
	mut c11 := false
	$if doubled + quad == 30 {
		c11 = true
	}
	check('doubled + quad == 30', c11, doubled + quad == 30)
	check('doubled + quad == 30', c11, true)
	mut c12 := false
	$if u8v + sum3 == 11 {
		c12 = true
	}
	check('u8v + sum3 == 11', c12, u8v + sum3 == 11)
	check('u8v + sum3 == 11', c12, true)
	mut c13 := false
	$if -i8v == 5 {
		c13 = true
	}
	check('-i8v == 5', c13, -i8v == 5)
	check('-i8v == 5', c13, true)
	mut c14 := false
	$if -i64s == -5 {
		c14 = true
	}
	check('-i64s == -5', c14, -i64s == -5)
	check('-i64s == -5', c14, true)
	mut c15 := false
	$if half * 4 == 10.0 {
		c15 = true
	}
	check('half * 4 == 10.0', c15, half * 4 == 10.0)
	check('half * 4 == 10.0', c15, true)
	mut c16 := false
	$if 2 * u8v + 1 == 11 {
		c16 = true
	}
	check('2 * u8v + 1 == 11', c16, 2 * u8v + 1 == 11)
	check('2 * u8v + 1 == 11', c16, true)
	println('done')
}
