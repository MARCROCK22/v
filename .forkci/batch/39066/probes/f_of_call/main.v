fn make() chan int {
	return chan int{cap: 1}
}

fn main() {
	queue := make()
	queue <- 1
	println(<-queue)
}
