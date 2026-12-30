fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	list := [chan int{cap: 1}, chan int{cap: 2}]!
	println(capacity(list[1]))
}
