fn text(o ?[]string) string {
	v := (o or { return 'none' }).clone()
	return '${v[0]}'
}

fn main() {
	mut all := [?[]string(['r'])]
	for mut o in all {
		if o != none {
			o[0] += 'x'
			println(o[0])
		}
	}
	println(text(all[0]))
}
