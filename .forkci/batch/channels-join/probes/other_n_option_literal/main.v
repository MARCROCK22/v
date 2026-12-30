fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := ?chan int{cap: 2}
	x := queue or { chan int{} }
	println(capacity(x))
}
