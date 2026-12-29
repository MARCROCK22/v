module lib

pub struct Cache[K, V] {
mut:
	m map[K]V
}

pub fn new_cache[K, V]() Cache[K, V] {
	return Cache[K, V]{}
}

pub fn (mut c Cache[K, V]) set(k K, v V) {
	c.m[k] = v
}

pub fn (c &Cache[K, V]) get(k K) ?V {
	return c.m[k] or { return none }
}

pub fn (c &Cache[K, V]) generic() int {
	return c.m.len
}

pub fn (c &Cache[K, V]) unused() []K {
	return c.m.keys()
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub fn Pair.of[A, B](a A, b B) Pair[A, B] {
	return Pair[A, B]{a, b}
}

pub fn (p Pair[A, B]) swap() Pair[B, A] {
	return Pair[B, A]{p.b, p.a}
}

pub fn unused[T](x T) T {
	return x
}

fn private_unused[T](x []T) ?T {
	return if x.len > 0 { x[0] } else { none }
}
