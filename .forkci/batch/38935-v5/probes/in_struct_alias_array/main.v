import other

struct Item {
	s string
}

fn (i Item) str() string {
	return 'main ${i.s}'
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
	println(Item{'x'})
}
