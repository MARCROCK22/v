fn make() chan int {
	return chan int{cap: 1}
}

const queue = make()

fn main() {
	queue <- 1
	println(<-queue)
}
