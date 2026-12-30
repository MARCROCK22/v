type Jobs = chan int

struct Worker {
mut:
	jobs Jobs
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut worker := Worker{}
	worker.jobs = Jobs{cap: 6}
	println(capacity(worker.jobs))
}
