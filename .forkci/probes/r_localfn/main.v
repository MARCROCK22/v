module main

import re

struct L {
	limit fn (int) int = unsafe { nil }
	inc   fn (int) int = inc
	tri   fn (int) int = triple
}

const table = [inc, triple, limit]

fn limit(n int) int {
	return n
}

fn twice(n int) int {
	return n * 2
}

fn inc(n int) int {
	return n + 1
}

fn triple(n int) int {
	return n * 3
}

fn label() string {
	return 'mine'
}

fn run(f fn (int) int) int {
	return f(10)
}

fn runs(f fn () string) string {
	return f()
}

fn g[T](x T) string {
	f := inc
	h := triple
	fs := [limit, twice, inc, triple]
	mut s := '${x} ${twice(4)} ${inc(1)} ${f(1)} ${triple(2)} ${h(2)} ${run(inc)} ${run(triple)} ${run(twice)} ${run(limit)} ${runs(label)}'
	for q in fs {
		s += ' ${q(1)}'
	}
	return s
}

fn main() {
	println(re.len())
	println('${limit(4)} ${twice(4)} ${inc(4)} ${triple(4)} ${label()}')
	f := inc
	h := triple
	println('${f(1)} ${h(1)}')
	println('${run(inc)} ${run(triple)} ${run(twice)} ${run(limit)} ${runs(label)}')
	l := L{}
	println('${l.inc(1)} ${l.tri(1)}')
	for q in table {
		println(q(1))
	}
	println(g(1))
	println(g('s'))
	println(ptr_str(inc) == ptr_str(f))
}
