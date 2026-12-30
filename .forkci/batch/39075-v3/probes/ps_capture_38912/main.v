fn main() {
	mut o := ?[]int([1, 2])
	show := fn [mut o] () {
		if o != none {
			println(o.str())
		}
	}
	show()
}
