module main


fn case_x_inner_local(round int) {
	for k in 0 .. 3 {
		text := 'r${k}${round}'
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 3, 1)
	}
}
