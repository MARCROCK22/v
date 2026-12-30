module main


fn case_x_issue(round int) {
	text := 'r${round}'
	for k in 0 .. 5 {
		cb := fn [text, k] () int {
			return text.len + k
		}
		check(cb() > 0, 1)
	}
}
