struct Worker {
	jobs chan int
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	worker := Worker{
		jobs: chan int{cap: 2}
	}
	worker.jobs <- 3
	x := <-worker.jobs
	println(x)
	println(capacity(worker.jobs))
}
