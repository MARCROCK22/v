import m

enum Level as i64 {
	e_all = m.all
	e_sum = m.sum
	e_all32 = m.all32
	e_over32 = m.over32
	e_from8 = m.from8
	e_shifted = m.shifted
	e_halved = m.halved
	e_rest = m.rest
}

fn main() {
	println("${i64(Level.e_all)} ${i64(Level.e_all) == i64(m.all)}")
	println("${i64(Level.e_sum)} ${i64(Level.e_sum) == i64(m.sum)}")
	println("${i64(Level.e_all32)} ${i64(Level.e_all32) == i64(m.all32)}")
	println("${i64(Level.e_over32)} ${i64(Level.e_over32) == i64(m.over32)}")
	println("${i64(Level.e_from8)} ${i64(Level.e_from8) == i64(m.from8)}")
	println("${i64(Level.e_shifted)} ${i64(Level.e_shifted) == i64(m.shifted)}")
	println("${i64(Level.e_halved)} ${i64(Level.e_halved) == i64(m.halved)}")
	println("${i64(Level.e_rest)} ${i64(Level.e_rest) == i64(m.rest)}")
}
