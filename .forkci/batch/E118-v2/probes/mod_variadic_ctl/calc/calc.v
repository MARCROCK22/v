module calc

pub const act = work

pub fn work(mut n []int, v ...int) {
	n << v
	n << v.len
}

pub fn run() {
	act2 := act
	mut a := [1]
	act2(mut a, 5, 6)
	act2(mut a)
	println(a)
}
