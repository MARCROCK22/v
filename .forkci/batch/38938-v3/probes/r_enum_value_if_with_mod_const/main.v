import m

enum Level {
	a = $if big ? { m.size } $else { m.size + 1 }
}

fn main() {
	println(int(Level.a))
}
