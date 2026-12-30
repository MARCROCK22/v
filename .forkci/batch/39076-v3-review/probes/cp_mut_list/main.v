fn add[T](x T, mut l []T) {
	l << x
}

fn run[T](o ?T) {
	mut l := []?T{}
	if o != none {
		add(o, mut l)
		add(o, mut l)
	}
	l << none
	for v in l {
		if w := v {
			println(w)
		} else {
			println('none')
		}
	}
}

fn main() {
	run(?int(3))
}
