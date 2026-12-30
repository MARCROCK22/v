__global queue = chan int{cap: 1}

fn main() {
	queue <- 1
	println(<-queue)
}
