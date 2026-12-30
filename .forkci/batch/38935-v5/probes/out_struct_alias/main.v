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
	check('interp', '${other.item()}', '${other.twin_item()}')
	check('str', other.item().str(), other.twin_item().str())
	check('list', '${other.item_list()}', '${other.twin_item_list()}')
	check('list_str', other.item_list().str(), other.twin_item_list().str())
	check('map', '${other.item_map()}', '${other.twin_item_map()}')
	check('box', '${other.item_box()}', '${other.twin_item_box()}')
	check('field', '${other.item_box().item}', '${other.twin_item_box().item}')
	x := other.item()
	y := other.twin_item()
	check('var', '${x}', '${y}')
	check('var_str', x.str(), y.str())
	if a := other.item_maybe() {
		if b := other.twin_item_maybe() {
			check('option', '${a}', '${b}')
		}
	}
	println(Item{'x'})
}
