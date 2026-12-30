module calc

pub const act = work

pub fn work(mut n []int, v ...int) {
	n << v
	n << v.len
}

pub fn run() {
	mut a := [1]
	act(mut a, 5, 6)
	act(mut a)
	println(a)
}
