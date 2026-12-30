type MaybeText = ?string

fn show(o MaybeText) {
	if o != none {
		println(o)
	}
}

fn main() {
	show(MaybeText('a'))
}
