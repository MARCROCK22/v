module lib

pub fn named[T](name string) T {
	return T{
		name: name
	}
}
