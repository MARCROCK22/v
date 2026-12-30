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
	$if i8v == -5 {
		c0 = true
	}
	check('i8v == -5', c0, i8v == -5)
	check('i8v == -5', c0, true)
	mut c1 := false
	$if i8v == 5 {
		c1 = true
	}
	check('i8v == 5', c1, i8v == 5)
	check('i8v == 5', c1, false)
	mut c2 := false
	$if i16v == 300 {
		c2 = true
	}
	check('i16v == 300', c2, i16v == 300)
	check('i16v == 300', c2, true)
	mut c3 := false
	$if i32v == -70000 {
		c3 = true
	}
	check('i32v == -70000', c3, i32v == -70000)
	check('i32v == -70000', c3, true)
	mut c4 := false
	$if intv == 7 {
		c4 = true
	}
	check('intv == 7', c4, intv == 7)
	check('intv == 7', c4, true)
	mut c5 := false
	$if i64v == 5000000000 {
		c5 = true
	}
	check('i64v == 5000000000', c5, i64v == 5000000000)
	check('i64v == 5000000000', c5, true)
	mut c6 := false
	$if i64s == 5 {
		c6 = true
	}
	check('i64s == 5', c6, i64s == 5)
	check('i64s == 5', c6, true)
	mut c7 := false
	$if i64s != 5 {
		c7 = true
	}
	check('i64s != 5', c7, i64s != 5)
	check('i64s != 5', c7, false)
	mut c8 := false
	$if u8v == 5 {
		c8 = true
	}
	check('u8v == 5', c8, u8v == 5)
	check('u8v == 5', c8, true)
	mut c9 := false
	$if u8v == 4 {
		c9 = true
	}
	check('u8v == 4', c9, u8v == 4)
	check('u8v == 4', c9, false)
	mut c10 := false
	$if u8v != 4 {
		c10 = true
	}
	check('u8v != 4', c10, u8v != 4)
	check('u8v != 4', c10, true)
	mut c11 := false
	$if 5 == u8v {
		c11 = true
	}
	check('5 == u8v', c11, 5 == u8v)
	check('5 == u8v', c11, true)
	mut c12 := false
	$if u16v == 65535 {
		c12 = true
	}
	check('u16v == 65535', c12, u16v == 65535)
	check('u16v == 65535', c12, true)
	mut c13 := false
	$if u32v == 4000000000 {
		c13 = true
	}
	check('u32v == 4000000000', c13, u32v == 4000000000)
	check('u32v == 4000000000', c13, true)
	mut c14 := false
	$if u64v == 18446744073709551615 {
		c14 = true
	}
	check('u64v == 18446744073709551615', c14, u64v == 18446744073709551615)
	check('u64v == 18446744073709551615', c14, true)
	mut c15 := false
	$if u64s == 6 {
		c15 = true
	}
	check('u64s == 6', c15, u64s == 6)
	check('u64s == 6', c15, true)
	mut c16 := false
	$if usz == 9 {
		c16 = true
	}
	check('usz == 9', c16, usz == 9)
	check('usz == 9', c16, true)
	mut c17 := false
	$if isz == -9 {
		c17 = true
	}
	check('isz == -9', c17, isz == -9)
	check('isz == -9', c17, true)
	mut c18 := false
	$if fl == 5.0 {
		c18 = true
	}
	check('fl == 5.0', c18, fl == 5.0)
	check('fl == 5.0', c18, true)
	mut c19 := false
	$if fl == 5.5 {
		c19 = true
	}
	check('fl == 5.5', c19, fl == 5.5)
	check('fl == 5.5', c19, false)
	mut c20 := false
	$if half == 2.5 {
		c20 = true
	}
	check('half == 2.5', c20, half == 2.5)
	check('half == 2.5', c20, true)
	println('done')
}
