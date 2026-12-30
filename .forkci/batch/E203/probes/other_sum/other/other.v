module other

pub type Box[T] = T | string

pub fn box() Box[int] {
	return Box[int](3)
}

pub type TwinBox[T] = T | string

pub fn twin_box() TwinBox[int] {
	return TwinBox[int](3)
}
