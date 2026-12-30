module units

pub struct Thing {
pub:
	n int
}

pub type Value = Thing | string

pub fn mixed[T](x T, y T) []bool {
	a := Value('a')
	b := Value(Thing{1})
	return [a == b, b == Value(Thing{1}), [a] == [b], x == y]
}
