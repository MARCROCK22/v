type Jobs = chan int

type SharedJobs = Jobs

fn main() {
	jobs := Jobs(chan int{cap: 2})
	shared_jobs := SharedJobs(jobs)
	println(shared_jobs.try_push(7))
	println(shared_jobs.cap)
	println(shared_jobs.len)
	shared_jobs.close()
	println(shared_jobs.closed)
}
