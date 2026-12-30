const queue = chan int{cap: 1}

fn main() {
	queue.close()
	x := <-queue or { 9 }
	println(x)
	println(queue.closed)
}
