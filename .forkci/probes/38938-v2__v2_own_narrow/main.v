const all = ~u8(0)
const b200 = u8(200)
const sum = b200 + b200
const all32 = ~u32(0)
const over32 = u64(~u32(0)) + 1
const from8 = int(~u8(0)) - 1
const neg8 = i8(-8)
const shifted = neg8 >> 1
const halved = -7 / 2
const rest = -9 % 5


enum Level as i64 {
	e_all = all
	e_sum = sum
	e_all32 = all32
	e_over32 = over32
	e_from8 = from8
	e_shifted = shifted
	e_halved = halved
	e_rest = rest
}

fn main() {
	println("${i64(Level.e_all)} ${i64(Level.e_all) == i64(all)}")
	println("${i64(Level.e_sum)} ${i64(Level.e_sum) == i64(sum)}")
	println("${i64(Level.e_all32)} ${i64(Level.e_all32) == i64(all32)}")
	println("${i64(Level.e_over32)} ${i64(Level.e_over32) == i64(over32)}")
	println("${i64(Level.e_from8)} ${i64(Level.e_from8) == i64(from8)}")
	println("${i64(Level.e_shifted)} ${i64(Level.e_shifted) == i64(shifted)}")
	println("${i64(Level.e_halved)} ${i64(Level.e_halved) == i64(halved)}")
	println("${i64(Level.e_rest)} ${i64(Level.e_rest) == i64(rest)}")
}
