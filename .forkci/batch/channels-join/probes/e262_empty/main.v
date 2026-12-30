fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := &chan int{}
	println(capacity(*queue))
}
