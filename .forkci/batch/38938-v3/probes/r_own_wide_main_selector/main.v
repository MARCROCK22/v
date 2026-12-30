module main

const max = u64(0xffffffffffffffff)
const half = main.max >> 1

enum Level as u64 {
	a = main.half
}

fn main() {
	println(u64(Level.a))
}
