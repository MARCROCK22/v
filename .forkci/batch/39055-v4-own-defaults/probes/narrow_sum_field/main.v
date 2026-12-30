fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = int | map[string]Item

struct Holder {
	data Data
}

fn read(h Holder) string {
	if h.data is map[string]Item {
		return h.data['a'].text
	}
	return 'int'
}

fn main() {
	println(read(Holder{ data: map[string]Item{} }))
}
