type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	n := 3
	queue := match n {
		3 { Jobs{cap: 1} }
		else { Jobs{cap: 2} }
	}
	println(capacity(queue))
}
