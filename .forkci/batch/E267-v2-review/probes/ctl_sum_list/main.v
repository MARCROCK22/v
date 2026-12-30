fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = []Item | int

fn read(data Data) int {
	if data is []Item {
		return data[0].size
	}
	return 0
}

fn main() {
	println(read(Data([Item{ text: 'a', size: 4 }])))
}
