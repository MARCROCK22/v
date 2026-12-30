interface Any {}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	any := Any(chan int{cap: 2})
	match any {
		chan int { println(capacity(any)) }
		else { println('something else') }
	}
}
