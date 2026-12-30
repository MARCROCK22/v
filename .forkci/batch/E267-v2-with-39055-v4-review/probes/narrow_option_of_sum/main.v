fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = int | map[string]Item

fn read(data ?Data) string {
	if data != none {
		if data is map[string]Item {
			return data['a'].text
		}
	}
	return 'other'
}

fn main() {
	println(read(Data(map[string]Item{})))
}
