const queue = chan int{cap: 1}

__global other = queue

fn main() {
	other <- 1
	println(<-queue)
}
