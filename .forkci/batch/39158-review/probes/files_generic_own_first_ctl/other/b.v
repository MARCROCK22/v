module other

import mid { Box }

pub struct W[T] {
pub:
	b Box[T]
}

pub fn g[T](v T) string {
	x := W[T]{
		b: mid.A[T]{
			x: v
		}
	}
	return if x.b is string { 'text' } else { 'struct ${v}' }
}
