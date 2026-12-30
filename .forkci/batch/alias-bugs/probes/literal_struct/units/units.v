module units

type Name = int

pub fn count[T](a T, b T) int {
	list := [a, b]
	return list.len
}
