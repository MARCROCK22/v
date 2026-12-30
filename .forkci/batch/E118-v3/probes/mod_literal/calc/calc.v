module calc

pub const act = fn (mut n []int, v int) {
	n << v
}


pub fn run() {
	mut a := [1]
	act(mut a, 2)
	println(a)
}
