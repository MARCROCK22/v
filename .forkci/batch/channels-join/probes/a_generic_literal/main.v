type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn make[T]() T {
	return T{}
}

fn main() {
	queue := make[Jobs]()
	println(capacity(queue))
}
