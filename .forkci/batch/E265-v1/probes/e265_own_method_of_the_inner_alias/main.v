type Jobs = chan int

type SharedJobs = Jobs

fn (jobs Jobs) close() string {
	return 'own close'
}

fn main() {
	jobs := SharedJobs(Jobs(chan int{cap: 2}))
	println(jobs.close())
	ch := chan int(jobs)
	println(ch.closed)
}
