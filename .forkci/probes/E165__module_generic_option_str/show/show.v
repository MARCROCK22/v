module show

pub fn value[T](x T) {
	o := ?T(x)
	if o != none {
		println(o.str())
	}
}
