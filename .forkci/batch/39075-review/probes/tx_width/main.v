fn text(mut a ?int) string {
	if a != none {
		return '${a:5}|${a:x}'
	}
	return 'none'
}

fn main() {
	mut p := ?int(255)
	println(text(mut p))

	p = none
	println(text(mut p))
}
