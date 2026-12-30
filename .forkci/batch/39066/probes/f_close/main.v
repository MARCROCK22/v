fn main() {
	queue := chan int{cap: 1}
	queue.close()
	x := <-queue or { 9 }
	println(x)
	println(queue.closed)
}
