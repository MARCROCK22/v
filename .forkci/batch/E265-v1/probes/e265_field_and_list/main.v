type Jobs = chan int

struct Worker {
	jobs Jobs
}

fn main() {
	worker := Worker{
		jobs: chan int{cap: 3}
	}
	println(worker.jobs.cap)
	worker.jobs.close()
	println(worker.jobs.closed)
	all := [Jobs(chan int{cap: 4})]
	println(all[0].cap)
	all[0].close()
	println(all[0].closed)
}
