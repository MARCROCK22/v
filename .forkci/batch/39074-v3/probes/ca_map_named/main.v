// a map as payload

fn main() {
	mut p := ?map[string]int({
		'b': 5
	})
	println(f(mut p))
	p = none
	println(f(mut p))
}

fn f(mut a ?map[string]int) int {
	h := fn [a] () int {
		v := a or { return -1 }
		return v['b']
	}
	return h()
}
