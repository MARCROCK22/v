module main



pub struct Box {
pub:
	k int
	v chan int = chan int{cap: 2}
}



fn main() {
	println(Box{}.v.cap)
}
