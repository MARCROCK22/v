module main

fn v_alias_nested_f(round int) Text {
	text := Text('r${round}')
	outer := fn [text] () Text {
		inner := fn [text] () Text {
			return text
		}
		return inner()
	}
	return outer()
}

fn case_v_alias_nested(round int) {
	got := v_alias_nested_f(round)
	check(got == Text('r${round}'), 1)
}
