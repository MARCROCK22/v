fn capacity(ch chan int) int {
	return ch.cap
}

fn new_queue(size int) ?chan int {
	return ?chan int{cap: size}
}

fn main() {
	ch := new_queue(3) or { panic('missing channel') }
	println(capacity(ch))
}
