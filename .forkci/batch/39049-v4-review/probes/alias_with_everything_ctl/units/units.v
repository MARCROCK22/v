module units

pub type Name = f64

pub fn show[T](a T, b T) string {
	return '${a} ${a.str()} ${a.size()} ${a == b} ${a < b} ${a in [b, a]}'
}
