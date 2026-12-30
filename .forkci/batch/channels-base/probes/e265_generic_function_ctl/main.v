fn finish[T](x T) {
	println(x.cap)
	x.close()
}

fn main() {
	jobs := chan int{cap: 2}
	finish(jobs)
	println(jobs.closed)
}
