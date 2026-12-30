module lib

import value { Mode }

// keep uses the import.
pub fn keep(m Mode) Mode {
	return m
}

pub struct Box[T] {
pub:
	v T
	m Mode = .on
}

pub fn (b Box[T]) is_on() bool {
	return b.v == .on
}

pub fn f[T](v T) string {
	b := Box[T]{ v: v }
	return '${b.v} ${b.is_on()} ${int(b.m)}'
}
