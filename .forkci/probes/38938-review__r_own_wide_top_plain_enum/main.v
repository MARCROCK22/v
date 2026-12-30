const max = u64(0xffffffffffffffff)
const top = int(max >> 60)

enum Level {
	e_top = top
}

fn main() {
	println("${int(Level.e_top)} ${int(Level.e_top) == int(top)}")
}
