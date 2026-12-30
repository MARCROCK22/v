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

interface Counted {
	n int
}

fn narrowed(mut p &Counted) int {
	if mut p is Item {
		old, step := p, 1
		return old.n + step
	}
	return 0
}

fn main() {
	mut p := &Counted(Item{
			n: 4
		})
	println(narrowed(mut p))
}
