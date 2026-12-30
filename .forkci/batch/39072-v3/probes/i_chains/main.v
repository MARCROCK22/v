type Items = []int

fn main() {
	mut items := Items([3, 1, 2])
	println(items.sorted(a < b).last() + 1)
	println(items.sorted().first() + 1)
	println(items.filter(it > 1).map(it * 2).last() + 1)
	println(items.clone().reverse().first() + 1)
	println(items[1..].last() + 1)
	println(items.repeat(2).last() + 1)
	println(items.map('${it}').last() + '!')
	items.first()
	items.pop()
	println(items.len)
}
