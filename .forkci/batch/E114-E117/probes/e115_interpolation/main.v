type MaybeInt = ?int

fn show(o MaybeInt) {
	if o != none {
		println('${o}')
		println(o + 1)
	}
}

fn main() {
	show(MaybeInt(7))
}
