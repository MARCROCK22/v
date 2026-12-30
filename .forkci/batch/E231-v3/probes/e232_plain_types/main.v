fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	flag := arguments().len > 0
	list, text := if flag {
		[1, 2], 'a'
	} else {
		[]int{}, 'b'
	}
	println('${list} ${text}')
}
