type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

__global queue = Jobs{cap: 2}
__global plain Jobs

fn main() {
	println(capacity(queue))
	println(capacity(plain))
}
