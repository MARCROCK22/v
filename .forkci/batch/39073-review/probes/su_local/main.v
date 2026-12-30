struct Cat {
	n int
}

type Value = Cat | int

fn describe(o ?Value) string {
	v := o or { return 'none' }
	return match v {
		Cat { 'cat' }
		int { 'int' }
	}
}

fn reset(mut o ?Value) {
	o = Value(7)
}

fn main() {
	mut o := ?Value(Value(Cat{3}))
	if o != none {
		if o is Cat {
			reset(mut o)
		}
	}
	println(describe(o))
}
