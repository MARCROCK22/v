fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queues := [&chan int{cap: 1}, &chan int{cap: 2}]
	for queue in queues {
		println(capacity(*queue))
	}
}
