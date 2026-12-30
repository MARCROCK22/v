const size = 3

fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn fails() !string {
	return error('no')
}

fn loud() ?int {
	println('loud')
	return 1
}

pub struct Box {
pub:
	k     int
	v     []int  = [1, 2].map(it + size)
	fixed [3]int = [3]int{init: index * 2}
	g     int    = if x := find(1) { x } else { 0 }
	e     string = fails() or { err.msg() }
}

pub struct Loud {
pub:
	n int = if x := loud() { x } else { 0 }
}

fn other() !string {
	return error('mine')
}

fn nine() ?int {
	return 9
}

fn no() bool {
	return false
}

fn main() {
	list := []Box{len: 2, init: Box{ k: index }}
	println(list.map(it.k))
	println(list[1].fixed)
	println(list[1].v)
}
