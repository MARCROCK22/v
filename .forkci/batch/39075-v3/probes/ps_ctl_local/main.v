fn main() {
	mut o := ?[]int([1, 2])
	if o != none {
		println(o.str())
	}
	f := ?[2]int([1, 2]!)
	if f != none {
		println(f.str())
	}
}
