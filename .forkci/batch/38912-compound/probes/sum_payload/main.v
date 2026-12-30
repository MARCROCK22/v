type Val = int | string

fn main() {
	mut o := ?Val(Val(3))
	if o != none {
		if mut o is int {
			o += 4
			println(o)
		}
	}
	if v := o {
		println(v)
	}
}
