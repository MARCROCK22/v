fn fill(mut jobs chan int) {
	jobs <- 1
	println(jobs.len)
	println(jobs.cap)
	jobs.close()
}

fn main() {
	mut jobs := chan int{cap: 2}
	fill(mut jobs)
	println(jobs.closed)
}
