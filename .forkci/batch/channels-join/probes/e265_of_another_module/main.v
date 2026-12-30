import work

fn main() {
	jobs := work.new_jobs(2)
	println(jobs.cap)
	println(jobs.try_push(work.Job{ n: 5 }))
	println(jobs.len)
	jobs.close()
	println(jobs.closed)
}
