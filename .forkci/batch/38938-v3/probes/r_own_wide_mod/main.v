const max = u64(0xffffffffffffffff)
const rest = max % 1000

enum Level as u64 {
	e_rest = rest
}

fn main() {
	println("${u64(Level.e_rest)} ${u64(Level.e_rest) == u64(rest)}")
}
