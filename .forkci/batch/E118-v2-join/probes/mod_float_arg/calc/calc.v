module calc

pub const act = work

pub fn work(mut n []f64, v f64) {
	n << v / 2
}

pub fn run() {
	mut a := [1.5]
	act(mut a, 3)
	println(a)
}
