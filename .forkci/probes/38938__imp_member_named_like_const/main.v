import m

enum Level {
	zero
	m
	size = m.size
	next
}

fn main() {
	println(int(Level.size))
	println(int(Level.next))
}
