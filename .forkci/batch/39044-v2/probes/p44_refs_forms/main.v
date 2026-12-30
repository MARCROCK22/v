@[heap]
struct Item {
mut:
	id int
}

mut items := [&Item{1}, &Item{2}]
mut kept := map[string]&Item{}
mut list := []&Item{}
for i, mut item in items {
	kept['k${i}'] = item
	list << item
	one := {
		'a': item
	}
	same := if i == 0 { item } else { items[1] }
	println(item == items[i])
	item.id += 10
	println((one['a'] or { panic('') }).id)
	println(same.id)
}
println(list[0].id)
println((kept['k1'] or { panic('') }).id)
