module jobs

pub struct Pair[T] {
pub:
	a T
	b T
}

struct Tag {
	n int
}

pub fn both[T](x T) []T {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	return t.wait()
}

pub fn all[T](f fn (T) []T, xs []T) [][]T {
	mut ts := []thread []T{}
	for x in xs {
		ts << spawn f(x)
	}
	return ts.wait()
}

pub fn pairs[T](x T) []Pair[T] {
	f := fn [T](x T) []Pair[T] {
		return [Pair[T]{x, x}]
	}
	t := spawn f(x)
	r := t.wait()
	return r
}

pub fn tags[T](x T, n int) int {
	f := fn [T](x T, n int) []Tag {
		return [Tag{n}, Tag{n + 1}]
	}
	t := spawn f(x, n)
	return t.wait()[1].n
}
