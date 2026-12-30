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
	$if low ** 2 == 25 {
		c0 = true
	}
	check('low ** 2 == 25', c0, low ** 2 == 25)
	check('low ** 2 == 25', c0, true)
	mut c1 := false
	$if -size ** 2 == -25 {
		c1 = true
	}
	check('-size ** 2 == -25', c1, -size ** 2 == -25)
	check('-size ** 2 == -25', c1, true)
	mut c2 := false
	$if -low ** 2 == -25 {
		c2 = true
	}
	check('-low ** 2 == -25', c2, -low ** 2 == -25)
	check('-low ** 2 == -25', c2, true)
	mut c3 := false
	$if ~low ** 2 == -26 {
		c3 = true
	}
	check('~low ** 2 == -26', c3, ~low ** 2 == -26)
	check('~low ** 2 == -26', c3, true)
	mut c4 := false
	$if low << 1 == -10 {
		c4 = true
	}
	check('low << 1 == -10', c4, low << 1 == -10)
	check('low << 1 == -10', c4, true)
	mut c5 := false
	$if low << 3 == -40 {
		c5 = true
	}
	check('low << 3 == -40', c5, low << 3 == -40)
	check('low << 3 == -40', c5, true)
	mut c6 := false
	$if neg ** 2 == 25 {
		c6 = true
	}
	check('neg ** 2 == 25', c6, neg ** 2 == 25)
	check('neg ** 2 == 25', c6, true)
	mut c7 := false
	$if doubled ** 2 == 100 {
		c7 = true
	}
	check('doubled ** 2 == 100', c7, doubled ** 2 == 100)
	check('doubled ** 2 == 100', c7, true)
	println('done')
}
