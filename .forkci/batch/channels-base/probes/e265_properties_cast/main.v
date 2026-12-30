type Jobs = chan int

fn main() {
	jobs := Jobs(chan int{cap: 2})
	jobs <- 1
	println(jobs.cap)
	println(jobs.len)
	println(jobs.closed)
}
