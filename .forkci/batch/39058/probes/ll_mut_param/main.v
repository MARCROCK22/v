fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	f := fn (mut o ?[]int) {
		if o == none {
			return
		}
		o << 3
		o[0] = 9
		println(o.len)
	}
	mut a := ?[]int([1])
	f(mut a)
	println(a or { []int{} })
}
