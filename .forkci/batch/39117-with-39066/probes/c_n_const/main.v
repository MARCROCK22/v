fn capacity(ch chan int) int {
	return ch.cap
}

const queue = chan int{cap: 2}
const empty = chan int{}

fn main() {
	queue <- 3
	x := <-queue
	println(x)
	println(capacity(queue))
	println(capacity(empty))
}
