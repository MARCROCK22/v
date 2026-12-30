const big = u64(1) << 40
const max = u64(0xffffffffffffffff)

enum Level as u64 {
	a = big
	b = max
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
}
