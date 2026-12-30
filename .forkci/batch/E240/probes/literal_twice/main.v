struct Cat {
	n int
}

type Value = Cat | int

fn reset(mut o ?Value) {
	o = Value(7)
}

fn describe(o ?Value) string {
	v := o or { return 'none' }
	return match v {
		Cat { 'cat' }
		int { 'int' }
	}
}

fn main() {
	f := fn (mut o ?Value) {
		if o != none {
			if o is Cat {
				reset(mut o)
			}
		}
	}
	mut o := ?Value(Value(Cat{3}))
	f(mut o)
	println(describe(o))
}
