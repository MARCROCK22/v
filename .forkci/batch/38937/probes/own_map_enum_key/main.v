module main

pub enum Kind {
	a
	b
}

pub struct Box {
pub:
	k int
	v map[Kind]int = {
		Kind.a: 1
		.b: 2
	}
}



fn main() {
	println(Box{}.v)
}
