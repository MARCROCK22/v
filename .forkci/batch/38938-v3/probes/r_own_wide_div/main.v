const max = u64(0xffffffffffffffff)
const third = max / 3

enum Level as u64 {
	e_third = third
}

fn main() {
	println("${u64(Level.e_third)} ${u64(Level.e_third) == u64(third)}")
}
