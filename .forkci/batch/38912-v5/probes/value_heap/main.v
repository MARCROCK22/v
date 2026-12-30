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

fn keep(mut refs []&Item) int {
	mut c := Item{
		n: 1
	}
	refs << &c
	old, step := c, 4
	c.n += step
	return old.n * 10 + c.n
}

fn main() {
	mut refs := []&Item{}
	println(keep(mut refs))
	println(refs[0].n)
}
