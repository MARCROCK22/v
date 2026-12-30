fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?map[string]int({'a': 1})
	f := fn [mut o] () {
		if o != none {
			o['a'] += 2
			o['b'] = 5
			o['b'] -= 1
			o['a'] *= 3
			println(o['a'])
		}
		println(text(o))
	}
	f()
	f()
}
