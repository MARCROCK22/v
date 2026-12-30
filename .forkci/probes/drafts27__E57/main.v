const queue = chan int{cap: 2}

fn main() {
	queue <- 1
	println(<-queue)
}
