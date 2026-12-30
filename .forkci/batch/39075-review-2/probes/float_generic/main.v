fn text[T](mut a ?T) string {
	if a != none {
		return '${a}'
	}
	return 'none'
}

fn main() {
	mut p := ?f64(1.5)
	println(text(mut p))
	p = none
	println(text(mut p))
}
