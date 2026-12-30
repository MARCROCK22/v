const size = $if big ? { 8 } $else { 4 }
const twice = size * 2 + 1

enum Level {
	a = size
	b = twice
}

fn main() {
	println("${int(Level.a)} ${int(Level.b)}")
}
