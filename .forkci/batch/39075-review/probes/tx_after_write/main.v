fn text(mut a ?[]int) string {
	if a != none {
		a << 3
		a[0] = 7
		return '${a}'
	}
	return 'none'
}

fn main() {
	mut p := ?[]int([1, 2])
	println(text(mut p))
	println(p or { []int{} })
	p = none
	println(text(mut p))
}
