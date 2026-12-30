fn capacity(ch chan int) int {
	return ch.cap
}

fn make(n int) ?chan int {
	if n == 0 {
		return none
	}
	return chan int{cap: n}
}

fn main() {
	queue := make(8) or { chan int{cap: 9} }
	println(capacity(queue))
	other := make(0) or { chan int{cap: 9} }
	println(capacity(other))
}
