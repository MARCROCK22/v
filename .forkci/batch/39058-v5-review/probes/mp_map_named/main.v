// a map as payload

fn main() {
	mut p := ?map[string]int(map[string]int{})
	f(mut p)
	q := p or { map[string]int{} }
	println(q['a'])
}

fn f(mut o ?map[string]int) {
	if o == none {
		return
	}
	o['a'] = 5
}
