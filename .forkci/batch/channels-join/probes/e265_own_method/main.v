type Jobs = chan int

fn (jobs Jobs) close() string {
	return 'own close'
}

fn (jobs Jobs) try_push(n int) string {
	return 'own try_push ${n}'
}

fn main() {
	jobs := Jobs(chan int{cap: 2})
	println(jobs.close())
	println(jobs.try_push(1))
	ch := chan int(jobs)
	println(ch.closed)
	println(ch.len)
}
