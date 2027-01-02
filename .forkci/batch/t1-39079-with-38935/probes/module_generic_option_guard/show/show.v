module show

pub fn value[T](x T) {
	o := ?T(x)
	if v := o {
		println('${v}')
	}
}
