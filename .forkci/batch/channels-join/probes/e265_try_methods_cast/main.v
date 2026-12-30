type Jobs = chan int

fn main() {
	jobs := Jobs(chan int{cap: 2})
	println(jobs.try_push(7))
	println(jobs.try_push(8))
	println(jobs.try_push(9))
	mut job := 0
	println(jobs.try_pop(mut job))
	println(job)
}
