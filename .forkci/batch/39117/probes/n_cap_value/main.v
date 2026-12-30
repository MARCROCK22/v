fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	n := 2
	println(capacity(chan int{cap: n + 1}))
	println(capacity(chan int{}))
}
