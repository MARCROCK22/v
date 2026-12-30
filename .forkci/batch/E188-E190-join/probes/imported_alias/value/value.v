module value

pub struct Data[T] {
pub:
	k int = 9
	v T
}

pub type Box[T] = Data[T]
