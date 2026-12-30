const queue = unsafe { chan int{cap: 1} }

fn main() {
	queue <- 1
	println(<-queue)
}
