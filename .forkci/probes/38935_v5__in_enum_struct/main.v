import other

enum Item {
	green
}

fn (i Item) str() string {
	return 'main enum'
}

fn check(name string, text string, twin string) {
	expected := twin.replace('Twin', '')
	if text == expected {
		println('${name} ok')
	} else {
		println('${name}: ${text} instead of ${expected}')
	}
}

fn main() {
	texts := other.item_texts()
	twins := other.twin_item_texts()
	for i, name in ['call', 'var', 'var_str', 'call_str', 'list', 'list_call', 'map', 'box'] {
		check(name, texts[i], twins[i])
	}
	println(Item.green)
}
