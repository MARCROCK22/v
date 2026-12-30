const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

type Adder = fn (mut n []int)

const typed = Adder(add_mut)

fn main() {
	mut a := [1]
	typed(mut a)
	println(a)
}
