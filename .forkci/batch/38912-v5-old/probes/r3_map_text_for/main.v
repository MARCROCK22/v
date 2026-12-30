fn text(o ?map[string]string) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut all := [?map[string]string({'a': 'r'})]
	for mut o in all {
		if o != none {
			o['a'] += 'x'
			o['b'] = 'c'
			o['b'] += 'd'
			println(o['a'])
			println(o['b'])
		}
	}
	println(text(all[0]))
}
