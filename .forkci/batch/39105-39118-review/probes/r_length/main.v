const half = u8(128)
const size = u32(5)
const small = u8(3)
const low = i8(-128)
const quotient = (i64(1) << 63) / i64(-1)
const letters = `z` - `a` + 1
const digit = u8(`9`) - `0`

fn main() {
	_ = [half + half]u8{} // u8, 0
	_ = [int(half) + int(half) - 256]u8{} // int, 0
	_ = [low / i8(-1)]u8{} // i8 quotient, -128
	_ = [i8(3) - 5]u8{} // i8, -2
	_ = [u8(16) ** 2]u8{} // u8 power, 0
	_ = [quotient]u8{} // i64 quotient that overflows
	_ = [small - 5]u8{} // allowed: u8, 254
	_ = [u16(3) - 5]u8{} // allowed: u16, 65534
	_ = [size - 6]u8{} // allowed: u32, 4294967295
	_ = [int(half) + int(half)]u8{} // allowed: int, 256
	_ = [letters]u8{} // allowed: rune, 26
	_ = [digit]u8{} // allowed: rune, 9
	_ = [u32(4000000000) / 1000000000]u8{} // allowed: u32, 4
}
