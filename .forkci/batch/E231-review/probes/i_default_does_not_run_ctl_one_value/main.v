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
	item := if flag {
		Item{
			text: 'a'
		}
	} else {
		Item{
			text: 'b'
		}
	}
	println(item.text)
}
