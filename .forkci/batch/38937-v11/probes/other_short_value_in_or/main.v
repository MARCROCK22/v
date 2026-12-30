pub enum Kind {
	a
	b = 5
}

struct Box {
	v Kind = Kind.from_string('b') or { .a }
}

fn main() {
	x := Kind.from_string('b') or { .a }
	println(int(x))
	println(int(Box{}.v))
}
