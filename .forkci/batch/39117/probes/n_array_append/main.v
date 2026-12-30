fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut list := []chan int{}
	list << chan int{cap: 7}
	println(capacity(list[0]))
}
