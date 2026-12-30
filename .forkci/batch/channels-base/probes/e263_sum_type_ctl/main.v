type Any = chan int | string

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	any := Any(chan int{cap: 2})
	if any is chan int {
		println(capacity(any))
	} else {
		println('something else')
	}
}
