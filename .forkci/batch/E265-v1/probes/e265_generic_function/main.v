type Jobs = chan int

fn finish[T](x T) {
	println(x.cap)
	x.close()
}

fn main() {
	jobs := Jobs(chan int{cap: 2})
	finish(jobs)
	ch := chan int(jobs)
	println(ch.closed)
}
