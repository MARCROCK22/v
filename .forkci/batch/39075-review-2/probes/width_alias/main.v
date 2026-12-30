type Num = int

fn text(mut a ?Num) string {
	if a != none {
		return '${a:5}|${a:x}'
	}
	return 'none'
}

fn main() {
	mut p := ?Num(Num(255))
	println(text(mut p))
	p = none
	println(text(mut p))
}
