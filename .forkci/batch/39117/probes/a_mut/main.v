type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut queue := Jobs{cap: 1}
	queue = Jobs{cap: 5}
	println(capacity(queue))
}
