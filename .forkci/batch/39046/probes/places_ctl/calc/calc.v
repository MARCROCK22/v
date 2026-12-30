module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

struct Counter {
	n int
}

fn (c Counter) next() int {
	return inc(c.n)
}

fn apply(f fn (int) int, n int) int {
	return f(n)
}

fn generic[T](v T) string {
	return '${v}:${inc(1)}'
}

pub fn get() string {
	f := inc
	fs := [inc, add_thousand]
	g := fn (n int) int {
		return inc(n) + 1
	}
	mut s := '${inc(1)} ${inc(inc(1))} ${f(2)} ${fs[0](3)} ${g(4)}'
	s += ' ${apply(inc, 5)} ${Counter{6}.next()} ${generic('t')} ${generic(7)}'
	s += ' ${[1, 2].map(inc(it))} ${[1, 2].map(inc)}'
	if inc(1) > 500 {
		s += ' big'
	}
	s += match inc(1) {
		1001 { ' m' }
		else { ' other' }
	}
	for i in 0 .. inc(-998) {
		s += ' ${i}'
	}
	defer {
		println('defer ${inc(8)}')
	}
	return s
}
