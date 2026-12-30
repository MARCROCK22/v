fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut queue := chan int{cap: 1}
	queue = chan int{cap: 5}
	println(capacity(queue))
}
