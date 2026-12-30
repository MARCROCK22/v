type Items = []int
type Table = map[string]int

fn main() {
	items := Items([1, 2])
	t := Table({
		'a': 1
	})
	println(items.last() + 'a')
	println(t.keys()[0] + 1)
	x := items.last()
	x.foo()
}
