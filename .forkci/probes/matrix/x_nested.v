module main


fn case_x_nested(round int) {
	text := 'r${round}'
	for _ in 0 .. 2 {
		outer := fn [text] () int {
			inner := fn [text] () int {
				return text.len
			}
			return inner() + inner()
		}
		check(outer() == 4 && outer() == 4, 1)
	}
	check(text == 'r${round}', 1)
}
