fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	n := 3
	queue := if n > 2 { chan int{cap: 1} } else { chan int{cap: 2} }
	println(capacity(queue))
}
