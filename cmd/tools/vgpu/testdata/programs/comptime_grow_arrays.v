struct SG1 {
mut:
	a []int
	b []bool
}

fn (mut s SG1) add(i int) {
	unsafe {
		s.a.grow_len(1)
		s.b.grow_len(1)
	}
	s.a[i] = i
	s.b[i] = false
}

fn g1_case() {
	mut s := SG1{}
	for i in 0 .. 20000 { s.add(i) }
	println(s.a.len)
	println(s.a.cap)
	println(s.a[19999])
	println(s.a[..5])
	println(s.b.cap)
}

fn g2_case() {
	mut a := [1, 2, 3]
	b := a[..2]
	unsafe { a.grow_len(2) }
	a[3] = 7
	a[4] = 8
	println(a)
	println(b)
	println(a.cap)
	mut c := [1, 2, 3, 4, 5]
	mut d := unsafe { c[..2] }
	unsafe { d.grow_len(1) }
	d[2] = 99
	println(c)
	println(d)
	unsafe { d.grow_len(0) }
	println(d.len)
	println(d.cap)
}

fn g3_case() {
	mut a := ['a']
	b := ['x', 'y', 'z']
	unsafe {
		a.push_many(b.data, b.len)
		a.push_many(b.data, 2)
	}
	println(a)
	println(a.cap)
	mut c := []int{cap: 10}
	unsafe { c.push_many([1, 2, 3].data, 3) }
	println(c)
	println(c.cap)
}

struct PG4 {
mut:
	x int
	y []int
}

fn g4_case() {
	mut a := [PG4{1, [1]}]
	b := [PG4{2, [2, 3]}, PG4{3, [4]}]
	unsafe { a.push_many(b.data, 2) }
	a[1].y << 9
	a[1].x = 5
	println(a)
	println(b)
	mut i := []i8{}
	unsafe { i.grow_len(3) }
	i[0] = -1
	i[1] = 2
	i[2] = 3
	println(i)
	println(i.cap)
}

fn main() {
	g1_case()
	g2_case()
	g3_case()
	g4_case()
}
