fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queues := chan chan int{cap: 1}
	queues <- chan int{cap: 2}
	queue := <-queues
	println(capacity(queue))
}
