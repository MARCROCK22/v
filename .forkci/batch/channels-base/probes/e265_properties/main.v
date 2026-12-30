type Jobs = chan int

fn run(jobs Jobs) {
	jobs <- 1
	println(jobs.cap)
	println(jobs.len)
	println(jobs.closed)
}

fn main() {
	run(chan int{cap: 2})
}
