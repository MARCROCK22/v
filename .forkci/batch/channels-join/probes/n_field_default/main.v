struct Worker {
	jobs chan int = chan int{cap: 2}
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	worker := Worker{}
	println(capacity(worker.jobs))
}
