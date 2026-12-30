fn capacity(ch chan int) int {
	return ch.cap
}

__global queue = chan int{cap: 2}
__global plain chan int

fn main() {
	println(capacity(queue))
	println(capacity(plain))
}
