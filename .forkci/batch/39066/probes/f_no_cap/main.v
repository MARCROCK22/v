fn main() {
	queue := chan int{}
	spawn fn (c chan int) {
		c <- 5
	}(queue)
	println(queue.cap)
	println(<-queue)
}
