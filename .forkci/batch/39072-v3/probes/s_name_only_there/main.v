import m

type Items = []int

fn main() {
	items := Items([1, 2, 3])
	println(items.total())
	println(m.Items(['a']).total())
}
