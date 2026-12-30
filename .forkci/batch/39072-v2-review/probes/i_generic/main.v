type Items = []int
type Table = map[string]int

struct Box[T] {
	items T
}

fn name[T](x T) string {
	return T.name
}

fn same[T](x T) T {
	return x
}

fn next[T](list []T) T {
	return list.last()
}

fn main() {
	items := Items([1, 2])
	t := Table({
		'a': 1
	})
	println(name(items.last()))
	println(name(items.clone()))
	println(name(items.filter(it > 1)))
	println(name(t.keys()))
	println(name(t.values()))
	println(same(items.last()) + 1)
	println(next(items.reverse()) + 1)
	println(next(t.keys()) + '!')
	b := Box[Items]{
		items: items
	}
	println(b.items.last() + 1)
}
