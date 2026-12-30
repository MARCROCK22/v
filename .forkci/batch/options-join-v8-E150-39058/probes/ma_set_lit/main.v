fn total(o ?map[string]int) int {
	mut s := 0
	if o == none {
		return -1
	}
	for _, v in o {
		s += v
	}
	return s
}

fn main() {
	run := fn (mut o ?map[string]int) int {
		if o != none {
			o['a'] += 2
			o['b'] = 4
			return o.len
		}
		return -5
	}
	mut p := ?map[string]int({
		'a': 1
	})
	mut n := ?map[string]int(none)
	println(run(mut p))
	println(total(p))
	println(run(mut n))
	println(total(n))
}
