const first = take(7)
const queue = chan int{cap: 1}

fn take(n int) int {
	queue <- n
	return <-queue
}

fn main() {
	println(first)
}
