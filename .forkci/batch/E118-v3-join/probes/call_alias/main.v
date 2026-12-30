const inc = pick()

fn add_mut(mut n []int) {
	n << 1000
}

type Adder = fn (mut n []int)

fn pick() Adder {
	return add_mut
}

fn main() {
	mut a := [1]
	inc(mut a)
	println(a)
}
