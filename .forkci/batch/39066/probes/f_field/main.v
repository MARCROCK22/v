struct Box {
	jobs chan int
	name string
}

fn main() {
	queue := Box{chan int{cap: 1}, 'b'}
	queue.jobs <- 1
	println(<-queue.jobs)
	println(queue.name)
}
