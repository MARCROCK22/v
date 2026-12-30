type Jobs = chan int

fn main() {
	jobs := Jobs(chan int{cap: 2})
	println(jobs.try_push('text'))
}
