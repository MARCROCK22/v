type MaybeInt = ?int

fn show(o MaybeInt) {
	if n := o {
		println(n)
	} else {
		println('none')
	}
	println(o or { -1 })
}

fn main() {
	show(MaybeInt(7))
	show(MaybeInt(none))
}
