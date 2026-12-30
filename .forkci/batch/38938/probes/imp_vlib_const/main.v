import math.bits

enum Level {
	a = bits.uint_size
}

fn main() {
	println(int(Level.a) in [32, 64])
}
