type Jobs = chan int

struct Worker {
	jobs Jobs
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	worker := Worker{
		jobs: Jobs{cap: 2}
	}
	worker.jobs <- 3
	x := <-worker.jobs
	println(x)
	println(capacity(worker.jobs))
}
