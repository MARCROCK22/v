import plain

struct Inner {
mut:
	n int
}

struct Two implements plain.Counter, plain.Named {
	items shared []Inner
	m     shared map[string]int
	other shared plain.Item
}

fn (t Two) count() int {
	a := rlock t.items {
		t.items.len
	}
	b := rlock t.m {
		t.m.len
	}
	return a + b + rlock t.other {
		t.other.n
	}
}

fn (t Two) name() string {
	return 'two'
}

struct Gen[T] implements plain.Counter {
	inner shared T
}

fn (g Gen[T]) count() int {
	return rlock g.inner {
		g.inner.n
	}
}

fn main() {
	t := Two{}
	lock t.items {
		t.items << Inner{1}
	}
	lock t.m {
		t.m['a'] = 1
	}
	lock t.other {
		t.other.n = 5
	}
	println(plain.Counter(t).count())
	println(plain.Named(t).name())
	g := Gen[Inner]{}
	lock g.inner {
		g.inner.n = 9
	}
	println(plain.Counter(g).count())
}
