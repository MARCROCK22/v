fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut all := [?map[string]int({'a': 1})]
	for mut o in all {
		if o != none {
			o['a']++
			o['c']++
			println(o['a'])
			println(o['c'])
		}
	}
	println(text(all[0]))
}
