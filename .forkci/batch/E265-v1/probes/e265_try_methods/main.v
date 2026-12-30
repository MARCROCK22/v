type Jobs = chan int

fn run(jobs Jobs) {
	println(jobs.try_push(7))
	println(jobs.try_push(8))
	println(jobs.try_push(9))
	mut job := 0
	println(jobs.try_pop(mut job))
	println(job)
}

fn main() {
	run(chan int{cap: 2})
}
