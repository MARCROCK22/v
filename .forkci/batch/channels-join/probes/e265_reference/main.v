type Jobs = chan int

fn finish(jobs &Jobs) {
	jobs.close()
}

fn put(jobs &Jobs) {
	println(jobs.try_push(1))
}

fn main() {
	jobs := Jobs(chan int{cap: 2})
	put(&jobs)
	finish(&jobs)
	ch := chan int(jobs)
	println(ch.len)
	println(ch.closed)
}
