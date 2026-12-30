type Jobs = chan int

fn fill(mut jobs Jobs) {
	jobs <- 1
	println(jobs.len)
	println(jobs.cap)
	jobs.close()
}

fn main() {
	mut jobs := Jobs(chan int{cap: 2})
	fill(mut jobs)
	println(jobs.closed)
}
