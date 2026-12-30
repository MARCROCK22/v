fn text(o ?[][]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?[][]int([[1, 2], [3]])
	f := fn [mut o] () {
		if o != none {
			o[0][1] += 3
			o[1] << 6
			o[1][0] = 8
			println(o)
		}
		println(text(o))
	}
	f()
	f()
}
