const max = u64(0xffffffffffffffff)
const half = max >> 1

enum Level as u64 {
	zero
	a = half
	b = max
}

fn name(l Level) string {
	return match l {
		.zero { "zero" }
		.a { "a" }
		.b { "b" }
	}
}

fn main() {
	println(name(.a))
	println(name(.b))
	println(Level.a)
	println(Level.b)
}
