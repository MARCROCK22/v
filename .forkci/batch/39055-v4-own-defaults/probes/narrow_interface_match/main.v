fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

interface Value {}

fn read(v Value) string {
	match v {
		map[string]Item { return v['a'].text }
		else { return 'other' }
	}
}

fn main() {
	items := map[string]Item{}
	println(read(items))
}
