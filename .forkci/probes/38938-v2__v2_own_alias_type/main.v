type Id = u8

const id = Id(3)
const n = int(Id(5)) + 1

enum Level {
	a = id
	b = n
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
