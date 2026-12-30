module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub struct Num {
pub:
	n int
}

pub fn (x Num) next() int {
	return x.n + 1
}

fn one() int {
	return 1
}

pub fn f[T](v T) string {
	x := Num{}
	m := {
		'a': 1
	}
	a := T.from(1) or { v }
	b := T.from(x.next()) or { v }
	c := T.from(if x.n == 0 { 1 } else { 0 }) or { v }
	d := T.from(m['a'] or { 0 }) or { v }
	e := T.from([0, 1][1]) or { v }
	g := T.from(one()) or { v }
	h := T.from('on') or { v }
	i := T.from_string('on') or { v }
	j := T.from(fn () int {
		return 1
	}()) or { v }
	return '${int(a)}${int(b)}${int(c)}${int(d)}${int(e)}${int(g)}${int(h)}${int(i)}${int(j)}'
}

pub fn g[T](n int) !T {
	return T.from(n)!
}
