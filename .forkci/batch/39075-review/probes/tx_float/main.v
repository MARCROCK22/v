fn text(mut a ?f64) string {
	if a != none {
		return '${a:.2f}'
	}
	return 'none'
}

fn main() {
	mut p := ?f64(1.5)
	println(text(mut p))

	p = none
	println(text(mut p))
}
