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

fn main() {
	f := fn (mut a ?Value) string {
		h := fn [a] () string {
			return describe(a)
		}
		return h()
	}
	mut p := ?Value(Value(3))
	println(f(mut p))
	p = none
	println(f(mut p))
}
