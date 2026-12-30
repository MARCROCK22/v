fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

interface Value {}

fn read(v Value) string {
	if v is map[string]Item {
		return v['a'].text
	}
	return 'other'
}

fn main() {
	println(read({
		'a': Item{
			text: 'given'
		}
	}))
	println(read(5))
}
