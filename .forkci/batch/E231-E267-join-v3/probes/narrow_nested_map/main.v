fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = int | map[string]map[string]Item

fn read(data Data) string {
	if data is map[string]map[string]Item {
		return data['a']['b'].text
	}
	return 'int'
}

fn main() {
	println(read(Data(map[string]map[string]Item{})))
}
