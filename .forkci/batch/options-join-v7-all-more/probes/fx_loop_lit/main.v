fn sum(o ?[2]int) int {
	v := o or { return -1 }
	return v[0] + v[1]
}

fn main() {
	run := fn (mut o ?[2]int) int {
		mut s := 0
		if o != none {
			for v in o {
				s += v
			}
		}
		return s
	}
	mut p := ?[2]int([1, 2]!)
	mut n := ?[2]int(none)
	println(run(mut p))
	println(sum(p))
	println(run(mut n))
	println(sum(n))
}
