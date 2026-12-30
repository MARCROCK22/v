module units

pub type Degree = f64

pub fn call[T](list []T) string {
	mut s := ''
	for x in list {
		s += x.shout()
	}
	return s + list.map(it.shout()).join('')
}
