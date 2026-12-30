type Num = f64

fn text(mut a ?Num) string {
	if a != none {
		return '${a:.2f}'
	}
	return 'none'
}

fn main() {
	mut p := ?Num(Num(1.5))
	println(text(mut p))
	p = none
	println(text(mut p))
}
