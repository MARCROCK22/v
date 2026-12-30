fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

interface Value {}

fn read(v Value) string {
	if v is []Item {
		return v[0].text
	}
	return 'other'
}

fn main() {
	println(read([Item{
		text: 'given'
	}]))
}
