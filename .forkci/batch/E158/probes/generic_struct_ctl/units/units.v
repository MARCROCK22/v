module units

pub type Degree = f64

pub struct Holder[T] {
pub mut:
	values []T
}

pub fn (mut h Holder[T]) add(x T) {
	h.values << x
}

pub fn (h Holder[T]) has(x T) bool {
	return x in h.values
}
