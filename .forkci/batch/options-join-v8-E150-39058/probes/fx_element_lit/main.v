fn sum(o ?[2]int) int {
	v := o or { return -1 }
	return v[0] + v[1]
}

fn main() {
	run := fn (mut o ?[2]int) int {
		if o != none {
			o[0] = 7
			return o[0] + o[1]
		}
		return -5
	}
	mut p := ?[2]int([1, 2]!)
	mut n := ?[2]int(none)
	println(run(mut p))
	println(sum(p))
	println(run(mut n))
	println(sum(n))
}
