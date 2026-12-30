type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn make[T]() T {
	return T{cap: 2}
}

fn main() {
	println(capacity(make[Jobs]()))
}
