module main

pub type Num = int

pub fn (a Num) + (b Num) Num {
	return Num(int(a) + int(b) + 100)
}

const one = Num(1)

pub struct Box {
pub:
	k int
	v Num = one + one
}



fn main() {
	println(int(Box{}.v))
}
