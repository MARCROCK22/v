fn text(o ?[]int) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut o := ?[]int([1, 2])
	f := fn [mut o] () {
		if o != none {
			o[0] += 2
			o[1] *= 3
			o[1]++
			o[0] <<= 1
			println(o)
		}
		println(text(o))
	}
	f()
	f()
}
