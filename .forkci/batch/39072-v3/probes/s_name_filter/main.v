import m

type Items = []int

fn main() {
	items := Items([1, 2])
	big := items.filter(it > 1)
	println(big)
	println(items.filter(it > 1).len + 1)
	println(m.make().last() + '!')
}
