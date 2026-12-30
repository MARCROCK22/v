const n = u8(200)
const sum = n + n
const size = int(sum)

enum Level {
	a = size
}

fn main() {
	println(int(Level.a) == size)
	println(int(Level.a))
}
