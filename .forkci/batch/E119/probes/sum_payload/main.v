type Val = int | string

fn show(mut o ?Val) {
	if o != none {
		p := &o
		println(*p)
	}
}

fn main() {
	mut o := ?Val(Val(3))
	show(mut o)
}
