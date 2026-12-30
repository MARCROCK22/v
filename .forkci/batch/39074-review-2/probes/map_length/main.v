fn main() {
	f := fn (mut a ?map[string]int) int {
		h := fn [a] () int {
			return if a == none { -1 } else { 1 }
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
