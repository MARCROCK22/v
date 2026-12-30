interface Any {}

type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	any := Any(Jobs(chan int{cap: 2}))
	if any is Jobs {
		println(capacity(any))
	} else {
		println('something else')
	}
}
