module main


fn case_x_nested_loop(round int) {
	text := 'r${round}'
	outer := fn [text] () int {
		mut n := 0
		for _ in 0 .. 2 {
			inner := fn [text] () int {
				return text.len
			}
			n += inner()
		}
		return n
	}
	check(outer() == 4 && outer() == 4, 1)
}
