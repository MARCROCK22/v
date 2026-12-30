const queue = chan int{cap: 2}

fn main() {
	queue <- 1
	queue <- 2
	println(queue.len)
	println(queue.cap)
	println(<-queue)
	println(<-queue)
}
