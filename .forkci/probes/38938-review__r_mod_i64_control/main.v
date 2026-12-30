import m

enum Level as i64 {
	e_half = m.half
}

fn main() {
	println("${i64(Level.e_half)} ${i64(Level.e_half) == i64(m.half)}")
}
