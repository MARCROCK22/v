module main

fn case_v_nested_mut(round int) {
	mut text := 'r${round}'
	outer := fn [mut text] () int {
		text += 'x'
		inner := fn [text] () int {
			return text.len
		}
		text += 'y'
		return inner() * 10 + text.len
	}
	check(outer() == 34, 1)
	check(outer() == 56, 2)
	check(text == 'r${round}', 3)
}
