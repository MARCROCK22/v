module main

pub type Dur = i64

pub const second = Dur(100)

pub struct Box {
pub:
	k int
	v Dur = 30 * second
}



fn main() {
	println(i64(Box{}.v))
}
