fn capacity(ch chan int) int {
	return ch.cap
}

interface Any {}

fn main() {
	any := Any(chan int{cap: 2})
	if any is chan int {
		println(capacity(any))
	}
}
