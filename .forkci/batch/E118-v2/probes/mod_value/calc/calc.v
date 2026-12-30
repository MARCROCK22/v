module calc

pub const act = work

pub fn work(mut n []int, v int) int {
	n << v
	return n.len
}

pub fn run() {
	mut a := [1]
	x := act(mut a, 2)
	println(x + act(mut a, 3))
	println(a)
}
