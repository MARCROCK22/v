struct Cat {
mut:
	n int
}

type Value = Cat | int

fn num(o ?Value) int {
	v := o or { return -1 }
	return match v {
		Cat { v.n }
		int { v }
	}
}

fn main() {
	run := fn (mut o ?Value) int {
		if o != none {
			o = Value(9)
			return num(o)
		}
		return -5
	}
	mut p := ?Value(Value(Cat{4}))
	mut n := ?Value(none)
	println(run(mut p))
	println(num(p))
	println(run(mut n))
	println(num(n))
}
