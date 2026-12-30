fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := {
		'a': Item{
			text: 'given'
			size: 1
		}
	}
	println(items['a'].text)
}
