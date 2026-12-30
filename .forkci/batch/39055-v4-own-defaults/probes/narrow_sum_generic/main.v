fn same[T](value T) T {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = int | map[string]Item

fn read(data Data) string {
	if data is map[string]Item {
		return data['a'].text
	}
	return 'int'
}

fn main() {
	println(read(Data(map[string]Item{})))
}
