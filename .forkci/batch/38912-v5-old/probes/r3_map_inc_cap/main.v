fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?map[string]int({'a': 1})
	f := fn [mut o] () {
		if o != none {
			o['a']++
			o['c']++
			println(o['a'])
			println(o['c'])
		}
		println(text(o))
	}
	f()
	f()
}
