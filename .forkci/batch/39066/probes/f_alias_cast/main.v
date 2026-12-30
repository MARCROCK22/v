type Jobs = chan int

fn main() {
	queue := Jobs(chan int{cap: 1})
	queue <- 1
	println(<-queue)
}
