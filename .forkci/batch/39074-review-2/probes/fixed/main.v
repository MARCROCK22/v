fn main() {
	f := fn (mut a ?[3]int) int {
		h := fn [a] () int {
			v := a or { return -1 }
		return v[2]
		}
		return h()
	}
	mut p := ?[3]int([7, 8, 9]!)
	println(f(mut p))
	p = none
	println(f(mut p))
}
