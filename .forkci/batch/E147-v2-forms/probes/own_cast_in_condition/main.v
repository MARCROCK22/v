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
	$if u8(size) == 5 {
		c0 = true
	}
	check('u8(size) == 5', c0, u8(size) == 5)
	check('u8(size) == 5', c0, true)
	mut c1 := false
	$if u8(size) == 4 {
		c1 = true
	}
	check('u8(size) == 4', c1, u8(size) == 4)
	check('u8(size) == 4', c1, false)
	mut c2 := false
	$if i64(size) + 1 == 6 {
		c2 = true
	}
	check('i64(size) + 1 == 6', c2, i64(size) + 1 == 6)
	check('i64(size) + 1 == 6', c2, true)
	mut c3 := false
	$if int(u8v) == 5 {
		c3 = true
	}
	check('int(u8v) == 5', c3, int(u8v) == 5)
	check('int(u8v) == 5', c3, true)
	mut c4 := false
	$if u8(size) == u8v {
		c4 = true
	}
	check('u8(size) == u8v', c4, u8(size) == u8v)
	check('u8(size) == u8v', c4, true)
	mut c5 := false
	$if f64(size) > 4.5 {
		c5 = true
	}
	check('f64(size) > 4.5', c5, f64(size) > 4.5)
	check('f64(size) > 4.5', c5, true)
	mut c6 := false
	$if i64(doubled) == 10 {
		c6 = true
	}
	check('i64(doubled) == 10', c6, i64(doubled) == 10)
	check('i64(doubled) == 10', c6, true)
	println('done')
}
