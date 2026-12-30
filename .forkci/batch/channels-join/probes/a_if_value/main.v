type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	n := 3
	queue := if n > 2 { Jobs{cap: 1} } else { Jobs{cap: 2} }
	println(capacity(queue))
}
