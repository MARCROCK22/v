type Jobs = chan int

fn finish(jobs Jobs) int {
	jobs.close()
	return jobs.cap
}

fn main() {
	jobs := chan int{cap: 2}
	println(finish(jobs))
	println(jobs.closed)
}
