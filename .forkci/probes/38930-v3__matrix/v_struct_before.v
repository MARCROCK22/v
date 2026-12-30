module main

fn case_v_struct_before(round int) {
	text := 'r${round}'
	if round >= 0 {
		item := Item{
			name: text
		}
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
		check(item.name.len == 2, 1)
	}
	check(text == 'r${round}', 2)
}
