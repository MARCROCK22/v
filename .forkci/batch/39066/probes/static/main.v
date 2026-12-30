fn main() {
	mut static queue := chan int{cap: 1}
	queue <- 1
	println(<-queue)
}
