struct Config {
	text string
	n    int
}

fn last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	c := Config{
		text: last('a', 'b')
		n:    last(1, 2)
	}
	println('${c.text} ${c.n} ${last('x', 'y')} ${last(1.5)}')
	list := [last(1), last(2, 3)]
	println(list.map(last(it, it * 2)))
	f := fn (n int) string {
		return last('no', 'n${n}')
	}
	println(f(3))
	for i in 0 .. last(5, 2) {
		println(i)
	}
	t := spawn last('w', 'thread')
	println(t.wait())
	defer {
		println(last('p', 'deferred'))
	}
	assert last(true, false) == false
}
