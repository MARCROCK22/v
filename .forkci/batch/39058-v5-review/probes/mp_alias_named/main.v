type MaybeInt = ?int

fn main() {
	mut p := MaybeInt(3)
	println(f(mut p))
}

fn f(mut o MaybeInt) int {
	if o == none {
		return -5
	}
	return o or { 0 }
}
