module calc

pub const act = work

pub fn work(mut n []int, v int) {
	n << v
}

pub fn run() {
	f := fn (mut n []int) {
		act(mut n, 4)
	}
	mut a := [1]
	f(mut a)
	println(a)
}
