type Jobs = chan int

fn main() {
	queue := Jobs{cap: 2}
	queue <- 1
	println(queue.cap)
	println(queue.len)
	println(queue.closed)
}
