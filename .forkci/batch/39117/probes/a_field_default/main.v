type Jobs = chan int

struct Worker {
	jobs Jobs = Jobs{cap: 2}
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	worker := Worker{}
	println(capacity(worker.jobs))
}
