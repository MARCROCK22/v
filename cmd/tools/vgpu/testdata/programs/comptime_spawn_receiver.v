struct Job {
mut:
	id   int
	name string
}

fn (j Job) run(start chan int, n int) int {
	return <-start + j.id + n
}

fn (j &Job) current(start chan int) int {
	return <-start + j.id
}

struct Pool {
mut:
	job Job
}

// A thread has a copy of a receiver that is not a reference.
fn main() {
	start := chan int{cap: 1}
	mut job := Job{
		id: 3
	}
	a := spawn job.run(start, 4)
	job.id = 9
	start <- 100
	println(a.wait())
	mut pool := Pool{
		job: job
	}
	b := spawn pool.job.run(start, 4)
	pool.job.id = 20
	start <- 100
	println(b.wait())
	mut jobs := [job, job]
	c := spawn jobs[1].run(start, 4)
	jobs[1].id = 30
	start <- 100
	println(c.wait())
	mut shown := &Job{
		id: 1
	}
	d := spawn shown.current(start)
	shown.id = 2
	start <- 100
	println(d.wait())
}
