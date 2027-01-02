struct P {
	a int
	s string
}

fn stack(n int) int {
	mut st := []int{}
	st << n
	mut sum := 0
	for st.len > 0 {
		x := st.pop()
		sum += x
		if x > 0 {
			st << x - 1
			if x % 2 == 0 {
				st << x / 2
			}
		}
	}
	return sum
}

fn give(n int) []int {
	mut r := []int{}
	for i in 0 .. n {
		r << i
	}
	return r
}

fn maybe(n int) ?[]P {
	mut r := []P{cap: 2}
	for i in 0 .. n {
		r << P{i, 'p${i}'}
		if r.len == 7 {
			return none
		}
	}
	if n == 3 {
		return r
	}
	r << P{9, 'last'}
	return r
}

fn res(n int) ![]string {
	mut r := ['a']
	for i in 0 .. n {
		r << 'x${i}'
	}
	r.trim(3)
	if n == 9 {
		return error('nine')
	}
	return r
}

fn two(n int) ([]int, int) {
	mut r := []int{}
	for i in 0 .. n {
		r << i * i
	}
	return r, r.len
}

fn dirty(n int) int {
	mut pad := [20]int{}
	for i in 0 .. 20 {
		pad[i] = i * n
	}
	mut z := []int{}
	z << 77
	z << 78
	return pad[3] + z.len
}

struct H {
mut:
	xs  []int
	all [][]int
}

fn keep(mut h H) {
	mut a := []int{}
	a << 1
	a << 2
	h.xs = a
	a << 3
	h.all << a
	a << 4
	h.all << a
	a.clear()
	a << 50
	println('${a} ${h.xs} ${h.all}')
}

fn loops() {
	mut all := [][]int{}
	for i in 0 .. 4 {
		mut row := []int{}
		for j in 0 .. i {
			row << j
		}
		if i in row {
			println('no')
		}
		println(row.len)
		for x in row {
			print(x)
		}
		println('')
		all << row.clone()
		row.clear()
		row << 9
		println(row[0])
	}
	for r in all {
		println(r)
	}
}

fn grow_in_loop() {
	mut xs := [1, 2, 3]
	for x in xs {
		if xs.len < 6 {
			xs << x * 10
		}
	}
	println(xs.len)
	for i := 0; i < xs.len; i++ {
		if xs[i] == 20 {
			xs << 5
		}
	}
	println(xs.len)
	xs = [4, 5]
	xs << 6
	println(xs[2])
	xs = xs[1..].clone()
	xs << 8
	println(xs[0] + xs.last() + xs.first())
}

fn text(mut out []string) string {
	mut parts := []string{}
	for i in 0 .. 5 {
		parts << 'p${i}'
		out << parts.join('-')
	}
	return parts.join(',')
}

fn closure() fn () int {
	mut c := []int{}
	c << 1
	c << 2
	f := fn [c] () int {
		return c.len
	}
	c << 3
	return f
}

fn inner() {
	mut s := []string{}
	s << 'a'
	s << 'b'
	t := 'in ${s.len} ${s}'
	s << 'c'
	println(t)
	u := s[1..].clone()
	s << 'd'
	s << 'e'
	println(u)
	println(s.pop() + s.pop())
	mut q := [1, 2, 3, 4]
	println(q.len)
	for q.len > 1 {
		q.trim(q.len - 1)
	}
	println(q[0])
	d := if q.len == 1 { q } else { [0] }
	q << 7
	println(d)
}

fn main() {
	println(stack(11))
	a := give(5)
	b := give(3)
	println(dirty(3))
	println(a)
	println(b)
	m := maybe(3) or { [] }
	m2 := maybe(4) or { [] }
	m3 := maybe(8) or { [] }
	println(dirty(4))
	println(m)
	println(m2)
	println(m3.len)
	r := res(5) or { ['e'] }
	r2 := res(9) or { [err.msg()] }
	t, n := two(6)
	println(dirty(5))
	println('${r} ${r2} ${t} ${n}')
	mut h := H{}
	keep(mut h)
	keep(mut h)
	println(h)
	loops()
	grow_in_loop()
	mut out := []string{}
	println(text(mut out))
	println(out)
	println(closure()())
	inner()
}
