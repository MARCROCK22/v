struct Box {
	jobs chan int
	name string
}


const queue = Box{
	jobs: chan int{cap: 1}
	name: 'b'
}

fn main() {
	jobs := queue.jobs
	jobs <- 1
	println(<-jobs)
	println(queue.name)
}
