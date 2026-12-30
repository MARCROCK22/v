module main



pub struct Box {
pub:
	k int
	v u8 = u8(200) + u8(100)
}



fn main() {
	println(Box{}.v)
}
