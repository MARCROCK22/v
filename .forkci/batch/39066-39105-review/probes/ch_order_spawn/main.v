const first = take()
const queue = chan int{cap: 1}

fn work() {
	queue <- 8
}

fn take() int {
	t := spawn work()
	t.wait()
	return <-queue
}

fn main() {
	println(first)
}
