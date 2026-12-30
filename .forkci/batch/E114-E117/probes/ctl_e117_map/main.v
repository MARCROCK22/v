import knowns

fn main() {
	mut items := map[string]knowns.Item{}
	items['a'] = knowns.Item{1}
	items['b'] = knowns.Item{2}
	items['b'].n++
	println(items['a'].n)
	println(items['b'].n)
	println(items['c'].n)
	println((items['c'] or { knowns.Item{7} }).n)
	println('a' in items)
	for key, item in items {
		println('${key} ${item.n}')
	}
	mut lists := map[string][]knowns.Item{}
	lists['x'] << knowns.Item{5}
	println(lists['x'].len)
}
