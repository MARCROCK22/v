struct Box {
	jobs chan int
	name string
}

fn main() {
	queue := Box{
		jobs: chan int{cap: 1}
		name: 'b'
	}
	jobs := queue.jobs
	jobs <- 1
	println(<-jobs)
	println(queue.name)
}
