fn capacity(ch chan int) int {
	return ch.cap
}

fn find(ok bool) ?chan int {
	if ok {
		return chan int{cap: 4}
	}
	return none
}

fn main() {
	one := find(false) or { chan int{cap: 2} }
	two := find(true) or { chan int{cap: 2} }
	println(capacity(one))
	println(capacity(two))
}
