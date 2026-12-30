fn capacity(ch chan int) int {
	return ch.cap
}

fn new_queue(size int) &chan int {
	return &chan int{cap: size}
}

fn main() {
	first := new_queue(1)
	second := new_queue(3)
	println(capacity(*first))
	println(capacity(*second))
}
