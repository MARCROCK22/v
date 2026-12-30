struct Worker {
mut:
	jobs chan int
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut worker := Worker{}
	worker.jobs = chan int{cap: 6}
	println(capacity(worker.jobs))
}
