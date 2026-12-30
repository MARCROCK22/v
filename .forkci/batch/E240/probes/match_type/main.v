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

fn f(mut o ?Value) {
	if o != none {
		match o {
			Cat { reset(mut o) }
			else {}
		}
	}
}

fn main() {
	mut o := ?Value(Value(Cat{3}))
	f(mut o)
	println(describe(o))
}
