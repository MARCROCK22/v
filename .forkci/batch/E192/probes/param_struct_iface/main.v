import other

struct Item {
	s string
}

fn (i Item) str() string {
	return 'main ${i.s}'
}

fn main() {
	texts := other.item_texts()
	twins := other.twin_item_texts()
	for i, name in ['param', 'param_str', 'cast', 'cast_str', 'loop', 'ref', 'option', 'closure', 'local', 'field', 'method'] {
		expected := twins[i].replace('Twin', '')
		if texts[i] == expected {
			println('${name} ok')
		} else {
			println('${name}: ${texts[i]} instead of ${expected}')
		}
	}
	println(Item{'x'})
}
