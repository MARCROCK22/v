module calc

pub const act = work

pub fn work(mut n []int, v int) {
	n << v
}

pub fn run() {
	act2 := act
	f := fn (mut n []int) {
		act2(mut n, 4)
	}
	mut a := [1]
	f(mut a)
	println(a)
}
