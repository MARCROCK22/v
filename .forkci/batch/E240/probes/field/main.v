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

struct Holder {
mut:
	o ?Value
}

fn f(mut h Holder) {
	if h.o != none {
		if h.o is Cat {
			reset(mut h.o)
		}
	}
}

fn main() {
	mut h := Holder{
		o: Value(Cat{3})
	}
	f(mut h)
	println(describe(h.o))
}
