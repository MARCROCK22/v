type Jobs = chan int

fn run(jobs Jobs) {
	jobs <- 1
	jobs.close()
	first := <-jobs or { -1 }
	second := <-jobs or { -1 }
	println(first)
	println(second)
}

fn main() {
	run(chan int{cap: 2})
}
