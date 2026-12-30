fn main() {
	queue := unsafe { chan int{cap: 1} }
	queue <- 1
	println(<-queue)
}
