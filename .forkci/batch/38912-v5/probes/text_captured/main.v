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
	mut s := 'ab'
	f := fn [mut s] () string {
		old, more := s, 'c'
		s += more
		return old + ' ' + s
	}
	println(f())
	println(s)
}
