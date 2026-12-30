module main

fn case_v_struct_after(round int) {
	text := 'r${round}'
	cb := fn [text] () string {
		return 'c' + text
	}
	if round >= 0 {
		item := Item{
			name: text
		}
		check(item.name.len == 2, 1)
	}
	check(cb() == 'cr${round}', 2)
}
