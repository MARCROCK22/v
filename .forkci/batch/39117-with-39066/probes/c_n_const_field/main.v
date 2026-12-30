fn capacity(ch chan int) int {
	return ch.cap
}

struct Worker {
	jobs chan int
}

const worker = Worker{
	jobs: chan int{cap: 2}
}

fn main() {
	println(capacity(worker.jobs))
}
