fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

interface Value {}

struct Holder {
	value Value
}

fn read(h Holder) string {
	if h.value is map[string]Item {
		return h.value['a'].text
	}
	return 'other'
}

fn main() {
	println(read(Holder{
		value: map[string]Item{}
	}))
}
