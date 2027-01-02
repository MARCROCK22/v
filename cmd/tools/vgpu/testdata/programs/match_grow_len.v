// grow_len() leaves what is already in the memory behind an array unchanged.
struct Elem {
mut:
	n int
	s string
	t []int
}

fn main() {
	mut a := []int{cap: 8}
	a << [1, 2, 3, 4, 5]
	a.trim(2)
	unsafe { a.grow_len(2) }
	println(a)
	mut e := []Elem{cap: 6}
	for i in 0 .. 4 {
		e << Elem{i, 'x${i}', [i]}
	}
	e.trim(1)
	unsafe { e.grow_len(4) }
	println(e.len)
	for x in e[..4] { println('${x.n} ${x.s} ${x.t}') }
	p := e.data
	mut view := unsafe { e[..e.len] }
	view.trim(2)
	println(e.data == p)
	unsafe { e.grow_len(1) }
	e[5].n = 7
	e[5].s = 'seven'
	println(e[5].s)
	mut s := ['a', 'b', 'c']
	s.clear()
	unsafe { s.grow_len(3) }
	println(s)
	mut b := []u8{len: 5, init: u8(index)}
	b.trim(0)
	unsafe { b.grow_len(4) }
	println(b)
}
