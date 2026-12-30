module calc

pub const act = fn (mut n []int, v int) {
	n << v
}


pub fn run() {
	act2 := act
	mut a := [1]
	act2(mut a, 2)
	println(a)
}
