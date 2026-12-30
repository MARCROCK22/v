module main

fn v_nested_returned_make(round int) fn () string {
	text := 'r${round}'
	outer := fn [text] () fn () string {
		return fn [text] () string {
			return text
		}
	}
	return outer()
}

fn case_v_nested_returned(round int) {
	cb := v_nested_returned_make(round)
	first := cb()
	second := cb()
	check(first == 'r${round}', 1)
	check(second == 'r${round}', 2)
}
