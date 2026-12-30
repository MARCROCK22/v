fn text(mut a ?[]int) string {
	if a != none {
		assert a == [1, 2], 'was ${a}'
		assert a.len == 2
		return '${a}'
	}
	return 'none'
}

fn main() {
	mut p := ?[]int([1, 2])
	println(text(mut p))

	p = none
	println(text(mut p))
}
