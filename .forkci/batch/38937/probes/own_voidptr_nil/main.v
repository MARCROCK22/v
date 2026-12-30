module main



pub struct Box {
pub:
	k int
	v voidptr = unsafe { nil }
}



fn main() {
	println(Box{}.v == unsafe { nil })
}
