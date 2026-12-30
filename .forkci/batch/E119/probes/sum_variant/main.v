type Val = int | string

fn show(mut o ?Val) {
	if o != none {
		if o is int {
			p := &o
			println(*p)
		}
	}
}

fn main() {
	mut o := ?Val(Val(3))
	show(mut o)
}
