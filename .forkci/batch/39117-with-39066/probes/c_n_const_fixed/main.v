fn capacity(ch chan int) int {
	return ch.cap
}

const list = [chan int{cap: 1}, chan int{cap: 3}]!

fn main() {
	println(capacity(list[1]))
}
