module units

pub type Degree = f64

pub fn name[T](a T) string {
	return T.name + typeof(a).name
}
