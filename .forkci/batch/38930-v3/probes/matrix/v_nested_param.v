module main

fn v_nested_param_make(text string) fn () int {
	outer := fn [text] () fn () int {
		return fn [text] () int {
			return text.len
		}
	}
	return outer()
}

fn case_v_nested_param(round int) {
	text := 'r${round}'
	cb := v_nested_param_make(text)
	check(cb() == 2, 1)
	check(text == 'r${round}', 2)
}
