fn add[T](o ?T, x T) T {
	mut r := o
	if r != none {
		r += x
		return r
	}
	return x
}

fn main() {
	println(add(?int(3), 4))
	println(add(?string('a'), 'b'))
	println(add(?f64(none), 1.5))
}
