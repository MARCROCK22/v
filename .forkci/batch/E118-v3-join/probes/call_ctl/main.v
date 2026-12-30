fn add_mut(mut n []int) {
	n << 1000
}

fn pick() fn (mut []int) {
	return add_mut
}

fn main() {
	inc := pick()
	mut a := [1]
	inc(mut a)
	println(a)
}
