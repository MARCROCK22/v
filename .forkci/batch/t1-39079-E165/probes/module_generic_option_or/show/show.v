module show

pub fn value[T](x T) {
	o := ?T(x)
	println('${o or { x }}')
}
