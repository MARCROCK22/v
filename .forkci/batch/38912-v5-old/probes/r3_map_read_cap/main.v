fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?map[string]int({'a': 1})
	f := fn [mut o] () {
		if o != none {
			println(o['z'] or { 7 })
			if v := o['a'] {
				println(v)
			}
			println('a' in o)
			println('z' in o)
			for k, v in o {
				println('${k}${v}')
			}
			o['b']++
		}
		println(text(o))
	}
	f()
	f()
}
