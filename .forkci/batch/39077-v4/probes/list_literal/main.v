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
	mut list := [1, 2]
	grow := fn (mut list []int) int {
		old, extra := list, 3
		list << extra
		return old.len * 10 + list.len
	}
	println(grow(mut list))
	println(list)
}
