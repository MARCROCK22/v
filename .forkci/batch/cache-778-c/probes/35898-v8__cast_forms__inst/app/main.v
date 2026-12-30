import other
import value { Value }

fn kind(v Value) string {
	return if v is int { 'i' } else { 's' }
}

fn pick(k int) Value {
	return if k == 0 { Value('x') } else { Value(1) }
}

fn show[T](k int, t T) string {
	b := if k == 0 { Value('x') } else { Value(1) }
	return if b is int { 'i ${value.name(b)}' } else { 's ${value.name(b)}' }
}

fn main() {
	other.touch()
	for k in 0 .. 2 {
		b := if k == 0 { Value('x') } else { Value(1) }
		println('${if b is int { 'i' } else { 's' }} ${value.name(b)}')
	}
	for k in 0 .. 2 {
		mut b := Value('y')
		b = match k {
			0 { Value('x') }
			else { Value(1) }
		}
		println('${if b is int { 'i' } else { 's' }} ${value.name(b)}')
	}
	for k in 0 .. 2 {
		b := pick(k)
		println('${if b is int { 'i' } else { 's' }} ${value.name(b)}')
	}
	for k in 0 .. 2 {
		println(show(k, 1))
	}
	a := [Value('x'), Value(1)]
	for b in a {
		println('${kind(b)} ${value.name(b)}')
	}
}
