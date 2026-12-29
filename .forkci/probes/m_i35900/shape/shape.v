module shape

pub struct Value {
pub:
	n int
}

pub fn (x Value) type_name() string {
	return if x.n == 0 { 'zero' } else { 'number' }
}
