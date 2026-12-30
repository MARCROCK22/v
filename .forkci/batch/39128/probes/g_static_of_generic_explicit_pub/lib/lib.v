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

pub fn f() string {
	e := Elm.new[string]('x')
	return '${e.val} ${e.n}'
}
