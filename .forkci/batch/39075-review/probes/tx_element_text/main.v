fn text(mut a ?[]int) string {
	if a != none {
		return a.map('<${it}>').join(',')
	}
	return 'none'
}

fn main() {
	mut p := ?[]int([1, 2])
	println(text(mut p))

	p = none
	println(text(mut p))
}
