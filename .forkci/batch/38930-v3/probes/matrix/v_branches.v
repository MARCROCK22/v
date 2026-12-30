module main

fn case_v_branches(round int) {
	text := 'r${round}'
	for k in 0 .. 3 {
		cb := if k == 1 {
			fn [text] () int {
				return text.len
			}
		} else {
			fn [text] () int {
				return text.len + 1
			}
		}
		check(cb() == if k == 1 { 2 } else { 3 }, 1)
	}
	check(text == 'r${round}', 2)
}
