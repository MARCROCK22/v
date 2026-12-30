type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn make(n int) ?Jobs {
	if n == 0 {
		return none
	}
	return Jobs{cap: n}
}

fn main() {
	queue := make(8) or { Jobs{cap: 9} }
	println(capacity(queue))
	other := make(0) or { Jobs{cap: 9} }
	println(capacity(other))
}
