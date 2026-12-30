fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = map[string]Item | int

fn read(data Data) string {
	return match data {
		map[string]Item { data['a'].text }
		int { 'int' }
	}
}

fn main() {
	println(read(Data(map[string]Item{})))
}
