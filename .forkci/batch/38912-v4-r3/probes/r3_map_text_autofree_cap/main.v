fn text(o ?map[string]string) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?map[string]string({'a': 'r'})
	f := fn [mut o] () {
		if o != none {
			o['a'] += 'x'
			o['b'] = 'c'
			o['b'] += 'd'
			println(o['a'])
			println(o['b'])
		}
		println(text(o))
	}
	f()
	f()
}
