// a map as payload

fn main() {
	f := fn (mut o ?map[string]int) {
		if o == none {
			return
		}
		o['a'] = 5
	}
	mut p := ?map[string]int(map[string]int{})
	f(mut p)
	q := p or { map[string]int{} }
	println(q['a'])
}
