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

type Num = int

enum Level {
	low
	high
}

fn make() int {
	return 5
}

const made = make()
const aliased = Num(5)
const rune_of = rune(97)
const level = int(Level.high)
const single = f32(1.5)
const cut = int(5.7)

fn main() {
	$if u8v + 251 == 0 {
		println('then')
	}
	$if u8v - 6 == 255 {
		println('then')
	}
	$if ~u8v == 250 {
		println('then')
	}
	$if u8v * 52 == 4 {
		println('then')
	}
	$if u8v << 6 == 64 {
		println('then')
	}
	$if made == 5 {
		println('then')
	}
	$if aliased == 5 {
		println('then')
	}
	$if rune_of == 97 {
		println('then')
	}
	$if level == 1 {
		println('then')
	}
	$if single == 1.5 {
		println('then')
	}
	$if i64v + 1 == 5000000001 {
		println('then')
	}
	$if cut == 5 {
		println('then')
	}
	println('main')
}
