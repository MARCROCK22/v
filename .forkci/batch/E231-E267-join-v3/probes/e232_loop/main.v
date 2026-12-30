fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	mut out := []string{}
	for i in 0 .. 3 {
		item, n := if i % 2 == 0 {
			Item{
				text: 'even'
			}, i
		} else {
			Item{
				text: 'odd'
			}, i
		}
		out << '${item.text}${n}'
	}
	println(out)
}
