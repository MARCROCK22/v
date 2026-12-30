module m



pub struct Box {
pub:
	k int
	v chan int = chan int{cap: 2}
}
