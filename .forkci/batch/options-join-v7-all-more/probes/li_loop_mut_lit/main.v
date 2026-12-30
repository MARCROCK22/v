fn total(o ?[]int) int {
	l := o or { return -1 }
	mut s := 0
	for v in l {
		s += v
	}
	return s
}

fn size(l []int) int {
	return l.len
}

fn main() {
	run := fn (mut o ?[]int) int {
		if o != none {
			for mut v in o {
				v *= 2
			}
			return o[1]
		}
		return -5
	}
	mut p := ?[]int([1, 2])
	mut n := ?[]int(none)
	println(run(mut p))
	println(total(p))
	println(run(mut n))
	println(total(n))
}
