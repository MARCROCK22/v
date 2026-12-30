type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

interface Any {}

fn main() {
	any := Any(Jobs{cap: 2})
	if any is Jobs {
		println(capacity(any))
	}
}
