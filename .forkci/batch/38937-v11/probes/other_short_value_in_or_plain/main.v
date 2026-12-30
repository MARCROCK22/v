pub enum Kind {
	a
	b = 5
}

fn main() {
	x := Kind.from_string('b') or { .a }
	println(int(x))
}
