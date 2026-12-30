fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := ?chan int(chan int{cap: 2})
	ch := queue or { panic('missing channel') }
	println(capacity(ch))
}
