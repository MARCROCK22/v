module main

fn case_v_address_taken(round int) {
	text := 'r${round}'
	p := &text
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
	check(p.len == 2, 2)
	check(text == 'r${round}', 3)
}
