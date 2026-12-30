type Jobs = chan int

fn main() {
	queue := Jobs(chan int{cap: 2})
	queue <- 1
	println(queue.cap)
	println(queue.len)
	println(queue.closed)
}
