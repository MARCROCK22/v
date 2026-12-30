fn unwrap[T](x T, d int) int {
	$if T is $option {
		return x or { d }
	} $else {
		return x
	}
}

fn run[T](o ?T) {
	if o != none {
		println(unwrap(o, 7))
	}
}

fn main() {
	run(?int(3))
}
