const inc = fn (mut n []int) {
	n << 1000
}

fn main() {
	mut a := [1]
	inc(mut a)
	println(a)
}
