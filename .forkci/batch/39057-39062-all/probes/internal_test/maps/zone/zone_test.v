module zone

import over

fn test_change() {
	value := over.change(Shared{"a", 1})
	assert value.label == "a!"
	assert value.text() == "zone a! 1"
	assert over.count() == 1
}
