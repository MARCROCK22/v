fn main() {
	unsafe {
		mut static queue := chan int{cap: 1}
		queue <- 1
		println(<-queue)
	}
}
