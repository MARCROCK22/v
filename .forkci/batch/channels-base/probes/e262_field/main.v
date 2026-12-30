fn capacity(ch chan int) int {
	return ch.cap
}

struct Worker {
	queue &chan int
}

fn main() {
	worker := Worker{
		queue: &chan int{cap: 4}
	}
	println(capacity(*worker.queue))
}
