struct Box {
	jobs chan int
	name string
}


const queue = Box{chan int{cap: 1}, 'b'}

fn main() {
	queue.jobs <- 1
	println(<-queue.jobs)
	println(queue.name)
}
