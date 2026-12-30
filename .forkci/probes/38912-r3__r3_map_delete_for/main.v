fn text(o ?map[string]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut all := [?map[string]int({'a': 1})]
	for mut o in all {
		if o != none {
			o['b'] = 2
			println(o.len)
			o.delete('a')
			println(o.len)
		}
	}
	println(text(all[0]))
}
