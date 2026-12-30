import m

enum Level as i64 {
	a = m.top
	b = max_int - 1
}

fn main() {
	println("${i64(Level.a) == i64(max_int)} ${i64(Level.b) == i64(max_int) - 1}")
}
