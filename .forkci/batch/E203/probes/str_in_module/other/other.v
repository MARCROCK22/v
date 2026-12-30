module other

pub struct Box[T] {
pub:
	v T
}

pub fn box() Box[int] {
	return Box[int]{3}
}

pub fn show_box() string {
	b := Box[int]{3}
	return '${b} ' + b.str()
}

pub fn (b Box[T]) show() string {
	return '${b} ' + b.str()
}

pub struct TwinBox[T] {
pub:
	v T
}

pub fn twin_box() TwinBox[int] {
	return TwinBox[int]{3}
}

pub fn show_twin_box() string {
	b := TwinBox[int]{3}
	return '${b} ' + b.str()
}

pub fn (b TwinBox[T]) show() string {
	return '${b} ' + b.str()
}
