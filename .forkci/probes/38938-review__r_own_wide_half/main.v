const max = u64(0xffffffffffffffff)
const half = max >> 1

enum Level as u64 {
	e_half = half
}

fn main() {
	println("${u64(Level.e_half)} ${u64(Level.e_half) == u64(half)}")
}
