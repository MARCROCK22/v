const max = u64(0xffffffffffffffff)
const half = max >> 1

enum Level as u64 {
	a = half
	b
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
}
