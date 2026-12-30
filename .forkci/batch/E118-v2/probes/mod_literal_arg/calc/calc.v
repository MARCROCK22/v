module calc

pub const act = work

pub fn work(mut n []int, v int) {
	n << v
}

pub fn run() {
	mut a := [1]
	act(mut a, 2)
	act(mut a, 1 + 2)
	println(a)
}
