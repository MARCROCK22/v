import m

enum Level {
	a = m.size
}

fn main() {
	println("${int(Level.a)} ${m.size}")
}
