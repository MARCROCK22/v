import unknowns

fn main() {
	mut items := map[string]unknowns.Item{}
	items['a'] = unknowns.Item{1}
	items['b'] = unknowns.Item{2}
	items['b'].n++
	println(items['a'].n)
	println(items['b'].n)
	println(items['c'].n)
	println((items['c'] or { unknowns.Item{7} }).n)
	println('a' in items)
	for key, item in items {
		println('${key} ${item.n}')
	}
	mut lists := map[string][]unknowns.Item{}
	lists['x'] << unknowns.Item{5}
	println(lists['x'].len)
}
