import m

enum Level as i64 {
	e_top = m.top
	e_half = m.half
	e_part = m.part
}

fn main() {
	println("${i64(Level.e_top)} ${i64(Level.e_top) == i64(m.top)}")
	println("${i64(Level.e_half)} ${i64(Level.e_half) == i64(m.half)}")
	println("${i64(Level.e_part)} ${i64(Level.e_part) == i64(m.part)}")
}
