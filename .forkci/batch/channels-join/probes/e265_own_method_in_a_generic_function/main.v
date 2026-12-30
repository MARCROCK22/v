type Jobs = chan int

fn (jobs Jobs) close() string {
	return 'own close'
}

fn finish[T](x T) {
	println(x.close())
}

fn main() {
	jobs := Jobs(chan int{cap: 2})
	finish(jobs)
	ch := chan int(jobs)
	println(ch.closed)
}
