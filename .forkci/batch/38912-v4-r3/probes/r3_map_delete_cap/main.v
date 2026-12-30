fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?map[string]int({'a': 1})
	f := fn [mut o] () {
		if o != none {
			o['b'] = 2
			println(o.len)
			o.delete('a')
			println(o.len)
		}
		println(text(o))
	}
	f()
	f()
}
