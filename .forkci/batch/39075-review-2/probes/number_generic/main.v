fn text[T](mut a ?T) string {
	if a != none {
		return '${a}|${a:5}'
	}
	return 'none'
}

fn main() {
	mut p := ?int(255)
	println(text(mut p))
	p = none
	println(text(mut p))
}
