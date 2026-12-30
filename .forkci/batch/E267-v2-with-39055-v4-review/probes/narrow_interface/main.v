fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

interface Value {}

fn read(v Value) string {
	if v is map[string]Item {
		return v['a'].text
	}
	return 'other'
}

fn main() {
	items := map[string]Item{}
	println(read(items))
	println(read(1))
}
