type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

struct Worker {
	jobs Jobs
}

const worker = Worker{
	jobs: Jobs{cap: 2}
}

fn main() {
	println(capacity(worker.jobs))
}
