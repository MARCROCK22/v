type MaybeInt = ?int

fn main() {
	f := fn (mut o MaybeInt) int {
		if o == none {
			return -5
		}
		return o or { 0 }
	}
	mut p := MaybeInt(3)
	println(f(mut p))
}
