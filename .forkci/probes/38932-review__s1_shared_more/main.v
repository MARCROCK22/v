import generics

struct Inner {
mut:
	n int
}

struct Two implements generics.Counter, generics.Named {
	items shared []Inner
	m     shared map[string]int
	other shared generics.Item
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

struct Gen[T] implements generics.Counter {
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
	println(generics.Counter(t).count())
	println(generics.Named(t).name())
	g := Gen[Inner]{}
	lock g.inner {
		g.inner.n = 9
	}
	println(generics.Counter(g).count())
}
