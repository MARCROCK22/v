struct Item {
mut:
	n int
}

fn (i &Item) twice() int {
	return i.n * 2
}

fn number(i &Item) int {
	return i.n
}

fn same(i &Item) &Item {
	return unsafe { i }
}

fn main() {
	mut p := &Item{
		n: 1
	}
	f := fn [mut p] () int {
		old, step := p, 4
		p.n += step
		return old.n
	}
	println(f())
	println(p.n)
}
