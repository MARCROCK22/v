import other

fn main() {
	texts := other.item_texts()
	twins := other.twin_item_texts()
	for i, name in ['param', 'cast', 'loop', 'ref', 'option', 'closure', 'local', 'field'] {
		expected := twins[i].replace('Twin', '')
		if texts[i] == expected {
			println('${name} ok')
		} else {
			println('${name}: ${texts[i]} instead of ${expected}')
		}
	}
}
