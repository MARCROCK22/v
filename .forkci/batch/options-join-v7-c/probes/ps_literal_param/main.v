fn main() {
	show := fn (mut o ?[]int) {
		if o != none {
			println(o.str())
		}
	}
	mut o := ?[]int([1, 2])
	show(mut o)
}
