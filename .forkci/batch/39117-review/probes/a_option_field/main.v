type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

struct Box {
	jobs ?Jobs
}

fn main() {
	box := Box{
		jobs: Jobs{cap: 2}
	}
	jobs := box.jobs or { Jobs{} }
	println(capacity(jobs))
}
