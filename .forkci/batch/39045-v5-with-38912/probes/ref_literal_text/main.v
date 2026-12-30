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
	change := fn (mut p &Item) int {
		old, step := p, 4
		p.n += step
		println('${old.n} ${step}')
		return old.n + step
	}
	println(change(mut p))
	println(p.n)
}
