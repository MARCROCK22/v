struct Ref {
	p &[]int
}

fn show(mut o ?[]int) {
	if o != none {
		r := Ref{
			p: &o
		}
		println(r.p.len)
		l := [&o]
		println(l[0].len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
