type Ages = map[string]int

fn text(o ?Ages) string {
	v := (o or { return 'none' }).clone()
	return '${v.len} ${v['a']} ${v['b']}'
}

fn main() {
	mut all := [?Ages(Ages({'a': 1}))]
	for mut o in all {
		if o != none {
			o['a'] += 2
			o['b'] = 5
			o['b'] -= 1
			o['a'] *= 3
			println(o['a'])
		}
	}
	println(text(all[0]))
}
