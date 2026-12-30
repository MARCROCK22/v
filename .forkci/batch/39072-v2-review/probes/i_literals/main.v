type Items = []int

struct Box {
	size int
}

fn main() {
	items := Items([1, 2])
	list := [items.last(), 3]
	println(list)
	table := {
		'a': items.last()
	}
	println(table['a'] + 1)
	println(Box{
		size: items.last() + 1
	}.size)
	fixed := [items.first(), items.last()]!
	println(fixed[1] + 1)
	copies := [items.clone(), items.reverse()]
	println(copies[1][0] + 1)
}
