module mid

import value { Value }

pub fn show(k int) string {
	b := if k == 0 { Value('x') } else { Value(1) }
	return if b is int { 'i' } else { 's' }
}

pub fn gen[T](k int, t T) string {
	b := match k {
		0 { Value('x') }
		else { Value(1) }
	}
	return if b is int { 'i' } else { 's' }
}
