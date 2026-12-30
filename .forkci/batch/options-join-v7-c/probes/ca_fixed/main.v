// a fixed array as payload

fn main() {
	f := fn (mut a ?[2]int) int {
		h := fn [a] () int {
			v := a or { return -1 }
			return v[1]
		}
		return h()
	}
	mut p := ?[2]int([4, 5]!)
	println(f(mut p))
	p = none
	println(f(mut p))
}
