module other

pub struct Box[T] {
pub:
	v T
}

pub fn box() Box[int] {
	return Box[int]{3}
}

pub struct TwinBox[T] {
pub:
	v T
}

pub fn twin_box() TwinBox[int] {
	return TwinBox[int]{3}
}

pub fn text[T](v T) string {
	return '${v}' + v.str()
}
