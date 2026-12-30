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

fn text(mut a ?Value) string {
	if a != none {
		return if '${a}' == '${Value(3)}' { 'same' } else { '${a}' }
	}
	return 'none'
}

fn main() {
	mut p := ?Value(Value(3))
	println(text(mut p))

	p = none
	println(text(mut p))
}
