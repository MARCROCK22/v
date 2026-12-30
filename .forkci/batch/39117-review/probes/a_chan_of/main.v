type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queues := chan Jobs{cap: 1}
	queues <- Jobs{cap: 2}
	queue := <-queues
	println(capacity(queue))
}
