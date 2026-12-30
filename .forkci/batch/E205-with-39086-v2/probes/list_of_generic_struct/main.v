struct Item[T] {
	v T
}

struct Job[T] {
	t thread []Item[T]
}

fn items[U](x U) []Item[U] {
	return [Item[U]{x}]
}

fn main() {
	j := Job[int]{
		t: spawn items(1)
	}
	println(j.t.wait()[0].v)
	k := Job[string]{
		t: spawn items('s')
	}
	println(k.t.wait()[0].v)
}
