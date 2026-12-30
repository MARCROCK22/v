type Val = int | string

fn show(o ?Val) {
	if o != none {
		if o is int {
			println(o)
			println(o + 1)
		}
	}
	if o != none && o is string {
		println(o)
	}
}

fn main() {
	show(Val(7))
	show(Val('a'))
}
