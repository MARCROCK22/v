fn main() {
	queue := chan int{}
	spawn fn (q chan int) {
		q <- 4
	}(queue)
	x := <-queue
	println(x)
}
