fn capacity(ch chan int) int {
	return ch.cap
}

const queue = &chan int{cap: 2}

fn main() {
	println(capacity(*queue))
}
