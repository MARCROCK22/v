type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut list := []Jobs{}
	list << Jobs{cap: 7}
	println(capacity(list[0]))
}
