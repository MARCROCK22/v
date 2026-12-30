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
	mut c := Item{
		n: 1
	}
	f := fn [mut c] () int {
		old, step := c, 4
		c.n += step
		return old.n * 10 + c.n
	}
	println(f())
	println(f())
	println(c.n)
}
