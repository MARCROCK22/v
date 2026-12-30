const queue = chan int{}

fn main() {
	spawn fn (c chan int) {
		c <- 5
	}(queue)
	println(queue.cap)
	println(<-queue)
}
