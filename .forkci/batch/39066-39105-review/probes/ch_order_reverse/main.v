struct Box {
	jobs chan int
}

const box = Box{
	jobs: queue
}
const same = queue
const queue = chan int{cap: size}
const size = compute()

fn compute() int {
	return 3
}

fn main() {
	box.jobs <- 1
	same <- 2
	println(<-queue)
	println(<-queue)
	println(queue.cap)
}
