fn capacity(ch chan int) int {
	return ch.cap
}

struct Box {
	jobs ?chan int
}

fn main() {
	box := Box{
		jobs: chan int{cap: 2}
	}
	jobs := box.jobs or { chan int{} }
	println(capacity(jobs))
}
