struct Jx1Pt {
mut:
	a int
	b int
}

struct Jx1Nn {
mut:
	p Jx1Pt
	q Jx1Pt
}

fn j1_churn() int {
	mut t := 0
	for i in 0 .. 50 {
		q := [Jx1Pt{i, i}, Jx1Pt{i, 7}]
		t += q[1].a
	}
	return t
}

fn j1_get(c bool, x Jx1Pt) int { return x.a + x.b }

fn j1_main() {
	n := j1_churn() % 7
	x := Jx1Pt{11, 12}
	y := Jx1Pt{n, 13}
	mut xs := []Jx1Pt{}
	for i in 0 .. 3 {
		xs << if i != 1 { x } else { Jx1Pt{0, 0} }
		j1_churn()
		xs << if i == 1 { Jx1Pt{5, 5} } else { y }
		j1_churn()
	}
	println(xs)
	println(x)
	println(y)
	for i in 0 .. 3 {
		xs[i] = if i != 1 { x } else { Jx1Pt{1, 0} }
		j1_churn()
		nn := Jx1Nn{
			p: if i != 1 { y } else { Jx1Pt{2, 0} }
			q: match i {
				0 { x }
				1 { y }
				else { Jx1Pt{3, 0} }
			}
		}
		j1_churn()
		println(nn)
	}
	println(xs)
	println(x)
	println(y)
	for i in 0 .. 3 {
		println(j1_get(true, if i != 1 { x } else { Jx1Pt{1, 0} }))
		j1_churn()
		z := if i != 1 { x } else { Jx1Pt{1, 0} }
		j1_churn()
		println(z)
		println(x)
		mut w := if i != 1 { x } else { Jx1Pt{1, 0} }
		w.a++
		println(w)
		println(x)
	}
	m := {
		'k': x
	}
	for k in ['k', 'z'] {
		xs << m[k] or { Jx1Pt{4, 4} }
		j1_churn()
		println(j1_get(false, m[k] or { Jx1Pt{4, 4} }))
		j1_churn()
		println(m)
		println(j1_get(false, m[k] or { y }))
	}
	println(y)
	println(xs)
}

struct Jx2Pt {
mut:
	a int
	b int
}

const cc = Jx2Pt{21, 22}

fn j2_churn() int {
	mut t := 0
	for i in 0 .. 50 {
		q := [Jx2Pt{i, i}, Jx2Pt{i, 7}]
		t += q[1].a
	}
	return t
}

fn j2_add(p Jx2Pt, q Jx2Pt) int { return p.a * 1000 + q.a }

fn j2_three(p Jx2Pt, q Jx2Pt, r int) int { return p.a * 1000 + q.a * 10 + r }

fn j2_main() {
	x := Jx2Pt{11, 12}
	mut xs := []Jx2Pt{}
	n := j2_churn() % 7
	for i in 0 .. 3 {
		v := j2_add(Jx2Pt{i, 1}, if i == 1 {
			k := i * 2
			j2_churn()
			Jx2Pt{k, k}
		} else {
			j := j2_add(Jx2Pt{1, 1}, Jx2Pt{2, 2})
			Jx2Pt{j, 1}
		})
		println(v)
		u := j2_three(Jx2Pt{i, 1}, Jx2Pt{i + 1, 2}, match i {
			0 {
				a := j2_add(Jx2Pt{7, 7}, Jx2Pt{8, 8})
				a + 1
			}
			1 {
				b := j2_add(x, cc)
				b
			}
			else {
				c := j2_add(cc, Jx2Pt{9, 9})
				j2_add(Jx2Pt{c, 1}, x)
			}
		})
		println(u)
		w := j2_add(Jx2Pt{1, 2}, Jx2Pt{2, 3}) + j2_add(Jx2Pt{3, 4}, Jx2Pt{i, n}) + if i > 0 {
			d := j2_add(Jx2Pt{4, 5}, Jx2Pt{5, 6})
			e := j2_add(Jx2Pt{d, 5}, Jx2Pt{5, 6})
			d + e
		} else {
			f := [Jx2Pt{1, 1}, Jx2Pt{2, 2}]
			f.len
		} + j2_add(Jx2Pt{6, 7}, x)
		println(w)
		xs << if i > 1 {
			j2_churn()
			cc
		} else {
			Jx2Pt{1, 1}
		}
		j2_churn()
		println(cc)
	}
	println(xs)
}

fn main() {
	j1_main()
	j2_main()
}
