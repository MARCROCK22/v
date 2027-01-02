// References to variables that hold one of several results, or the value of a guard or an `or` block.
fn swap2(a int, b int) (int, int) {
	return b, a
}

fn names(n int) (string, []string, map[string]int, f64) {
	return 'n${n}', ['a', 'b'], {
		'k': n
	}, 1.5
}

fn add(p &int, n int) int {
	return unsafe { *p } + n
}

fn maybe(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	v7, mut v8 := swap2(1, 2)
	mut v22 := unsafe { &v8 }
	unsafe {
		*v22 = *v22 + 3
	}
	println('${v7} ${v8}')
	v8 = 20
	println(add(v22, 1))
	mut s, mut l, mut m, mut f := names(3)
	ps := unsafe { &s }
	pl := unsafe { &l }
	pm := unsafe { &m }
	pf := unsafe { &f }
	s += '!'
	l << 'c'
	m['z'] = 1
	f *= 2
	unsafe {
		println(*ps)
		println(*pl)
		println(*pm)
		println(*pf)
	}
	mut a, mut b := 1, 'x'
	pa := &a
	pb := &b
	a++
	b = 'y'
	println('${*pa} ${*pb}')
	if mut g := maybe(4) {
		pg := &g
		g++
		println(*pg)
	}
	mut sum := 0
	for i in 0 .. 3 {
		mut x, mut y := swap2(i, i * 10)
		r := unsafe { &x }
		x += 100
		y++
		sum += unsafe { *r } * y
	}
	println(sum)
}
