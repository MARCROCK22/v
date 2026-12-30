struct Item {
	n int
}

type Value = Item | []int | bool | f64 | int | map[string]int | string

fn plain(v Value) string {
	return match v {
		Item { 'Item ${v}' }
		[]int { 'list ${v}' }
		bool { 'bool ${v}' }
		f64 { 'f64 ${v}' }
		int { 'int ${v}' }
		map[string]int { 'map ${v}' }
		string { 'string ${v}' }
	}
}

fn option(v ?Value) string {
	if v != none {
		return match v {
			Item { 'Item ${v}' }
			[]int { 'list ${v}' }
			bool { 'bool ${v}' }
			f64 { 'f64 ${v}' }
			int { 'int ${v}' }
			map[string]int { 'map ${v}' }
			string { 'string ${v}' }
		}
	}
	return 'none'
}

fn main() {
	values := [Value(Item{3}), Value([1, 2]), Value(true), Value(1.5), Value(7), Value({
		'a': 1
	}), Value('x')]
	for v in values {
		println(option(v) == plain(v))
	}
	println(option(Value(7)))
	println(option(Value('x')))
	println(option(none))
}
