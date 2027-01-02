enum Kind {
	a
	b
	c
}

struct P {
	x int
	y string
}

fn name(s string) string {
	return s + '!'
}

fn check(s string, n int, k Kind, p P) int {
	mut r := 0
	if s in ['', 'main', 'builtin'] {
		r += 1
	}
	if s !in ['x', name('m'), 'y'] {
		r += 2
	}
	if n in [n, 2, n + 1] && s in [s, name(s)] {
		r += 4
	}
	if k in [Kind.a, .b] || n in [int(k), 3] {
		r += 8
	}
	if p in [P{1, 'a'}, P{2, 'b'}] {
		r += 16
	}
	list := [1, 2, n]
	if n in list && n in if n > 3 { [n] } else { list } {
		r += 32
	}
	if n in list {
		r += 64
	}
	if [1, n] in [[1, 2], [1, 3]] {
		r += 128
	}
	if f64(n) in [1.0, 2.0] {
		r += 256
	}
	return r
}

fn main() {
	for s in ['', 'main', 'x', 'm!', 'q'] {
		for n in 0 .. 5 {
			println('${s} ${n} ${check(s, n, unsafe { Kind(n % 3) }, P{n, 'b'})}')
		}
	}
	mut t := 0
	for i in 0 .. 1000000 {
		if 'abc' in ['x', 'y', 'z'] || i in [t, 5] {
			t++
		}
	}
	println(t)
}
