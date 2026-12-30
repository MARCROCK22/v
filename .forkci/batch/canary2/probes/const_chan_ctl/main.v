fn main() {
	queue := chan int{cap: 2}
	queue <- 1
	println(<-queue)
}
