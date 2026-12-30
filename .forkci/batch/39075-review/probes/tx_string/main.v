fn text(mut a ?string) string {
	if a != none {
		return '${a}${a} ${a.len}'
	}
	return 'none'
}

fn main() {
	mut p := ?string('abc')
	println(text(mut p))

	p = none
	println(text(mut p))
}
