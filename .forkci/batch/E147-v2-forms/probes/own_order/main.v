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
	$if i8v < 0 {
		c0 = true
	}
	check('i8v < 0', c0, i8v < 0)
	check('i8v < 0', c0, true)
	mut c1 := false
	$if i8v > -6 {
		c1 = true
	}
	check('i8v > -6', c1, i8v > -6)
	check('i8v > -6', c1, true)
	mut c2 := false
	$if i16v >= 300 {
		c2 = true
	}
	check('i16v >= 300', c2, i16v >= 300)
	check('i16v >= 300', c2, true)
	mut c3 := false
	$if i64v > 4999999999 {
		c3 = true
	}
	check('i64v > 4999999999', c3, i64v > 4999999999)
	check('i64v > 4999999999', c3, true)
	mut c4 := false
	$if u8v < 6 {
		c4 = true
	}
	check('u8v < 6', c4, u8v < 6)
	check('u8v < 6', c4, true)
	mut c5 := false
	$if u8v < 5 {
		c5 = true
	}
	check('u8v < 5', c5, u8v < 5)
	check('u8v < 5', c5, false)
	mut c6 := false
	$if u8v <= 5 {
		c6 = true
	}
	check('u8v <= 5', c6, u8v <= 5)
	check('u8v <= 5', c6, true)
	mut c7 := false
	$if u16v > 65534 {
		c7 = true
	}
	check('u16v > 65534', c7, u16v > 65534)
	check('u16v > 65534', c7, true)
	mut c8 := false
	$if u32v > 3999999999 {
		c8 = true
	}
	check('u32v > 3999999999', c8, u32v > 3999999999)
	check('u32v > 3999999999', c8, true)
	mut c9 := false
	$if u64s > 5 {
		c9 = true
	}
	check('u64s > 5', c9, u64s > 5)
	check('u64s > 5', c9, true)
	mut c10 := false
	$if usz >= 10 {
		c10 = true
	}
	check('usz >= 10', c10, usz >= 10)
	check('usz >= 10', c10, false)
	mut c11 := false
	$if fl > 4.5 {
		c11 = true
	}
	check('fl > 4.5', c11, fl > 4.5)
	check('fl > 4.5', c11, true)
	mut c12 := false
	$if half < 2.5 {
		c12 = true
	}
	check('half < 2.5', c12, half < 2.5)
	check('half < 2.5', c12, false)
	mut c13 := false
	$if half <= 2.5 {
		c13 = true
	}
	check('half <= 2.5', c13, half <= 2.5)
	check('half <= 2.5', c13, true)
	println('done')
}
