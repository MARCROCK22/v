type Jobs = chan int

const queue = Jobs(chan int{cap: 1})

fn main() {
	queue <- 1
	println(<-queue)
}
