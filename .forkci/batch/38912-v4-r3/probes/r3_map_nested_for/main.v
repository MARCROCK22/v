fn text(o ?map[string]map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut all := [?map[string]map[string]int({'a': {'b': 1}})]
	for mut o in all {
		if o != none {
			o['a']['b'] += 2
			o['a']['c'] = 5
			o['a']['c']++
			println(o['a']['b'])
		}
	}
	println(text(all[0]))
}
