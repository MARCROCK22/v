fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := chan int{cap: 2}
	reference := &queue
	println(capacity(*reference))
}
