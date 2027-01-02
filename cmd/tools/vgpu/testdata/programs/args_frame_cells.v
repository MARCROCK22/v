struct Cache {
mut:
	ptrs [64]int
	rows [8]string
	list []int
	n    int
}

struct Box {
mut:
	p &int = unsafe { nil }
}

fn C.memcpy(voidptr, voidptr, usize) voidptr

fn probe(v int, mut p [64]int, mut r [8]string) int {
	p[v] = v + p.len
	r[v & 7] = 'r${v}'
	return p[v]
}

fn keep_slice(mut p [64]int) []int {
	return p[1..4]
}

fn whole(mut p [64]int) [64]int {
	p[2] = 7
	return p
}

fn (mut c Cache) run(i int) int {
	return probe(i, mut c.ptrs, mut c.rows)
}

fn read(p &int) int {
	return *p
}

fn set(p &int, v int) {
	unsafe {
		*p = v
	}
}

fn keep(p &int) &int {
	return p
}

fn word_of(s string) u64 {
	mut first := u64(0)
	mut last := u64(0)
	unsafe {
		vmemcpy(&first, s.str, 8)
		vmemcpy(&last, s.str + s.len - 8, 8)
	}
	return first ^ (last * 3)
}

fn cells() &int {
	mut a := 5
	set(&a, 6)
	a++
	mut b := read(&a)
	b += 2
	p := keep(&b)
	mut box := Box{}
	box.p = &a
	b++
	a++
	println('${a} ${b} ${*p} ${*box.p}')
	mut d := 0
	e := unsafe { &int(vmemcpy(&d, &a, 4)) }
	d += 10
	return e
}

fn clobber(n int) int {
	x := [n, n + 1, n + 2, n + 3, n + 4, n + 5, n + 6, n + 7, n + 8, n + 9]!
	return if n > 0 { clobber(n - 1) + x[n % 10] } else { x[0] }
}

fn main() {
	mut c := &Cache{}
	println(c.run(3) + c.run(5))
	s := keep_slice(mut c.ptrs)
	w := whole(mut c.ptrs)
	e := cells()
	println(clobber(30))
	println(s)
	println('${w[2]} ${w[3]} ${c.ptrs[2]} ${c.rows[3]} ${*e}')
	println(word_of('hello world, hello'))
	mut t := u64(0)
	for i in 0 .. 500000 {
		mut x := i
		mut y := i + 1
		unsafe { C.memcpy(&x, &y, 4) }
		t += u64(x) + word_of('abcdefghij') + u64(c.run(i & 63))
	}
	println(t)
}
