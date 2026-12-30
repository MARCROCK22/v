fn text(o ?map[int][2]int) string {
	v := (o or { return 'none' }).clone()
	return '${v.len}'
}

fn main() {
	mut o := ?map[int][2]int({1: [3, 4]!})
	f := fn [mut o] () {
		if o != none {
			o[1][0] += 5
			o[1][1] = 9
			println(o[1][0])
			println(o[1][1])
		}
		println(text(o))
	}
	f()
	f()
}
