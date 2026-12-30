fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

interface Value {}

fn read(v Value) string {
	if v is map[string][2]Item {
		return v['a'][1].text
	}
	return 'other'
}

fn main() {
	items := map[string][2]Item{}
	println(read(items))
}
