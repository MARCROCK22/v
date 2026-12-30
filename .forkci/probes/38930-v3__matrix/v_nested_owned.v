module main

fn v_nested_owned_make(round int) fn () int {
	text := 'r${round}'.to_owned()
	outer := fn [text] () fn () int {
		return fn [text] () int {
			return text.len
		}
	}
	return outer()
}

fn case_v_nested_owned(round int) {
	cb := v_nested_owned_make(round)
	check(cb() == 2, 1)
	check(cb() == 2, 2)
}
