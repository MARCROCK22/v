fn text(o ?map[string][]int) string {
	v := (o or { return 'none' }).clone()
	return '${v.len}'
}

fn main() {
	mut o := ?map[string][]int({'a': [1]})
	f := fn [mut o] () {
		if o != none {
			o['a'] << 2
			o['a'][0] += 4
			o['b'] = [7]
			println(o['a'])
		}
		println(text(o))
	}
	f()
	f()
}
