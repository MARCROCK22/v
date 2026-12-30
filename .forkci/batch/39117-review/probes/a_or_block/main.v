type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn find(ok bool) ?Jobs {
	if ok {
		return Jobs{cap: 4}
	}
	return none
}

fn main() {
	one := find(false) or { Jobs{cap: 2} }
	two := find(true) or { Jobs{cap: 2} }
	println(capacity(one))
	println(capacity(two))
}
