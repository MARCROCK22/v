struct Counter {
mut:
	n int
}

fn slot(mut p &Counter) int {
	old := p
	p.n++
	return old.n
}

fn on_fixed(mut a [2]int) {
	old := a
	a[0] = 9
	println(old)
}

fn on_array(mut a []int) {
	old := a
	a << 9
	println(old.len)
}

fn main() {
	mut c := &Counter{
		n: 3
	}
	println(slot(mut c))
	mut refs := [c]
	for mut r in refs {
		old := r
		r.n++
		println(old.n)
	}
	mut f := [1, 2]!
	on_fixed(mut f)
	mut a := [1, 2]
	on_array(mut a)
	g := fn [mut a] () int {
		old := a
		a << 1
		return a.len - old.len
	}
	println(g())
}
