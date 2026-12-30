module lib

pub struct Elm[T] {
pub:
	val T
	n   int
}

pub fn Elm.new[T](val T) Elm[T] {
	return Elm[T]{
		val: val
		n:   4
	}
}

pub fn g[T](x T) string {
	e := Elm.new[T](x)
	return '${e.val} ${e.n}'
}

pub fn f() string {
	return g('x')
}
