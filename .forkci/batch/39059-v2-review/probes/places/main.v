struct Receiver {
	n int = 7
}

struct Config {
	text string
	n    int
}

fn (r Receiver) last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	r := Receiver{}
	c := Config{
		text: r.last('a', 'b')
		n:    r.last(1, 2)
	}
	println('${c.text} ${c.n} ${r.last('x', 'y')} ${r.last(1.5)}')
	list := [r.last(1), r.last(2, 3)]
	println(list.map(r.last(it, it * 2)))
	f := fn [r] (n int) string {
		return r.last('no', 'n${n}')
	}
	println(f(3))
	for i in 0 .. r.last(5, 2) {
		println(i)
	}
	t := spawn r.last('w', 'thread')
	println(t.wait())
	defer {
		println(r.last('p', 'deferred'))
	}
	assert r.last(true, false) == false
}
