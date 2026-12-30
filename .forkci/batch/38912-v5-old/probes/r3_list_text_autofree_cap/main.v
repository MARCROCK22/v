fn text(o ?[]string) string {
	v := (o or { return 'none' }).clone()
	return '${v[0]}'
}

fn main() {
	mut o := ?[]string(['r'])
	f := fn [mut o] () {
		if o != none {
			o[0] += 'x'
			println(o[0])
		}
		println(text(o))
	}
	f()
	f()
}
