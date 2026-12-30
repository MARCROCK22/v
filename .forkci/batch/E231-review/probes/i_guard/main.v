fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn find(k int) ?Item {
	if k == 0 {
		return none
	}
	return Item{
		text: 'found'
	}
}

fn main() {
	for k in 0 .. 2 {
		item, n := if v := find(k) {
			v, 1
		} else {
			Item{
				text: 'no'
			}, 0
		}
		println('${item.text} ${n}')
	}
}
