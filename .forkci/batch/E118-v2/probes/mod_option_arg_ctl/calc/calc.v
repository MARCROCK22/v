module calc

pub const act = work

pub fn work(mut n []int, v ?int) {
	n << v or { 9 }
}

pub fn run() {
	act2 := act
	mut a := [1]
	act2(mut a, 2)
	act2(mut a, none)
	println(a)
}
