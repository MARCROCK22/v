struct Cat {
	n int
}

type Value = Cat | int

fn reset(mut o ?Value) {
	o = Value(7)
}

fn f(mut o ?Value) {
	if o != none {
		if o is Cat {
			reset(mut o)
		}
	}
}

fn main() {
	mut o := ?Value(Value(Cat{3}))
	f(mut o)
	v := o or { return }
	println(v is int)
}
