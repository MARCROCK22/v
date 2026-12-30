const neg = -1

enum Level as u64 {
	a = neg
}

fn main() {
	println(u64(Level.a))
}
