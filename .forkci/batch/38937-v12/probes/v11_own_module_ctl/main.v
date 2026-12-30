pub enum Kind {
	a
	b = 5
}

struct Box {
	v Kind = Kind.from_string('b') or { Kind.a }
	w Kind = Kind.from(5) or { Kind.a }
}

fn main() {
	println(int(Box{}.v))
	println(int(Box{}.w))
}
