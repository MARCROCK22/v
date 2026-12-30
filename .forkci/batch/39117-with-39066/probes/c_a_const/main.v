type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

const queue = Jobs{cap: 2}
const empty = Jobs{}

fn main() {
	queue <- 3
	x := <-queue
	println(x)
	println(capacity(queue))
	println(capacity(empty))
}
