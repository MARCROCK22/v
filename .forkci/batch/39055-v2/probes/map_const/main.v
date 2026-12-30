fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
const items = {
	'b': Item{
		text: 'other'
	}
}

fn main() {
	println(items['a'].text)
	println(items['b'].text)
}
