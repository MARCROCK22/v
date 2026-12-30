fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = map[string]Item | int

fn read(data Data) string {
	if data is map[string]Item {
		return data['a'].text
	}
	return 'int'
}

fn main() {
	println(read(Data(map[string]Item{})))
	println(read(Data(1)))
}
