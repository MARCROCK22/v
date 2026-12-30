fn capacity(ch chan int) int {
	return ch.cap
}

fn make[T]() T {
	return T{}
}

fn main() {
	queue := make[chan int]()
	println(capacity(queue))
}
