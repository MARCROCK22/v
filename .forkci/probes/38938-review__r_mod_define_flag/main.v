import m

enum Level {
	a = m.size
	b = m.twice
}

fn main() {
	println("${int(Level.a)} ${int(Level.b)} ${int(m.Own.a)}")
}
