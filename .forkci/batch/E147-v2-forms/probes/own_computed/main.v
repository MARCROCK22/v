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
	$if doubled == 10 {
		c0 = true
	}
	check('doubled == 10', c0, doubled == 10)
	check('doubled == 10', c0, true)
	mut c1 := false
	$if doubled == 11 {
		c1 = true
	}
	check('doubled == 11', c1, doubled == 11)
	check('doubled == 11', c1, false)
	mut c2 := false
	$if quad == 20 {
		c2 = true
	}
	check('quad == 20', c2, quad == 20)
	check('quad == 20', c2, true)
	mut c3 := false
	$if diff == -2 {
		c3 = true
	}
	check('diff == -2', c3, diff == -2)
	check('diff == -2', c3, true)
	mut c4 := false
	$if neg == -5 {
		c4 = true
	}
	check('neg == -5', c4, neg == -5)
	check('neg == -5', c4, true)
	mut c5 := false
	$if inv == -6 {
		c5 = true
	}
	check('inv == -6', c5, inv == -6)
	check('inv == -6', c5, true)
	mut c6 := false
	$if shl == 40 {
		c6 = true
	}
	check('shl == 40', c6, shl == 40)
	check('shl == 40', c6, true)
	mut c7 := false
	$if masked == 4 {
		c7 = true
	}
	check('masked == 4', c7, masked == 4)
	check('masked == 4', c7, true)
	mut c8 := false
	$if cube == 125 {
		c8 = true
	}
	check('cube == 125', c8, cube == 125)
	check('cube == 125', c8, true)
	mut c9 := false
	$if rest == 2 {
		c9 = true
	}
	check('rest == 2', c9, rest == 2)
	check('rest == 2', c9, true)
	mut c10 := false
	$if large {
		c10 = true
	}
	check('large', c10, large)
	check('large', c10, true)
	mut c11 := false
	$if !large {
		c11 = true
	}
	check('!large', c11, !large)
	check('!large', c11, false)
	mut c12 := false
	$if listed {
		c12 = true
	}
	check('listed', c12, listed)
	check('listed', c12, true)
	mut c13 := false
	$if sum3 == 6 {
		c13 = true
	}
	check('sum3 == 6', c13, sum3 == 6)
	check('sum3 == 6', c13, true)
	mut c14 := false
	$if same == 5 {
		c14 = true
	}
	check('same == 5', c14, same == 5)
	check('same == 5', c14, true)
	mut c15 := false
	$if nested == 5 {
		c15 = true
	}
	check('nested == 5', c15, nested == 5)
	check('nested == 5', c15, true)
	mut c16 := false
	$if triple == 3.0 {
		c16 = true
	}
	check('triple == 3.0', c16, triple == 3.0)
	check('triple == 3.0', c16, true)
	println('done')
}
