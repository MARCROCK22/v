import m

type Items = []int

fn main() {
	items := Items([1, 2])
	mut b := items.clone()
	b << 4
	println(b.len)
	println(items.clone().len + 1)
	println(m.make().last() + '!')
}
