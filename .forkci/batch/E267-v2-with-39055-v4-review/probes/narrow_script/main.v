fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Data = int | map[string]Item

data := Data(map[string]Item{})
if data is map[string]Item {
	println(data['a'].text)
}
