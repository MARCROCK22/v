struct Counter {
mut:
	n int
}

fn main() {
	mut names := ['a', 'b']
	for mut s in names {
		old, more := s, '!'
		s += more
		println(old + s)
	}
	mut m := {
		'k': Counter{1}
	}
	for k, mut v in m {
		old, key := v, k
		v.n = 5
		println('${key} ${old.n} ${v.n}')
	}
	mut lists := [[1], [2]]
	for mut l in lists {
		old, n := l, 9
		l << n
		println(old.len + l.len)
	}
	mut fixed := [Counter{1}, Counter{2}]!
	for mut c in fixed {
		old, n := c, 5
		c.n += n
		println(old.n + c.n)
	}
}
