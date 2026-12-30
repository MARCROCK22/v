type Jobs = chan int

fn main() {
	jobs := Jobs(chan int{cap: 2})
	jobs.close(error('no more jobs'))
	job := <-jobs or {
		println(err.msg())
		-1
	}
	println(job)
}
