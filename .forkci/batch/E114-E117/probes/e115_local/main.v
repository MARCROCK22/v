type MaybeInt = ?int

fn main() {
	o := MaybeInt(7)
	if o != none {
		println(o)
	}
}
