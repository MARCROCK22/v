struct Worker {
	jobs chan int
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	worker := Worker{}
	println(capacity(worker.jobs))
}
