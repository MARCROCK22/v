import m

type Items = []int

fn main() {
	items := Items([1, 2])
	println(items.last() + 1)
	println(m.make().last() + '!')
}
