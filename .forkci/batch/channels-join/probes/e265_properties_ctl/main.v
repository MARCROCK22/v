fn run(jobs chan int) {
	jobs <- 1
	println(jobs.cap)
	println(jobs.len)
	println(jobs.closed)
}

fn main() {
	run(chan int{cap: 2})
}
