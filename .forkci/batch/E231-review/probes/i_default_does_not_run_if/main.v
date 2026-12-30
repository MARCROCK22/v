fn noisy() string {
	println('ran')
	return 'default'
}

struct Item {
	text string = noisy()
}

fn main() {
	flag := arguments().len > 0
	println(noisy())
	item, n := if flag {
		Item{
			text: 'a'
		}, 1
	} else {
		Item{
			text: 'b'
		}, 2
	}
	println('${item.text} ${n}')
}
