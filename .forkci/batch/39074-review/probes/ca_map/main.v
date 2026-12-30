// a map as payload

fn main() {
	f := fn (mut a ?map[string]int) int {
		h := fn [a] () int {
			v := a or { return -1 }
			return v['b']
		}
		return h()
	}
	mut p := ?map[string]int({
		'b': 5
	})
	println(f(mut p))
	p = none
	println(f(mut p))
}
