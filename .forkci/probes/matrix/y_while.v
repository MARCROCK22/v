module main


fn case_y_while(round int) {
	text := 'r${round}'
	mut k := 0
	for k < 5 {
		k++
		if k == 2 {
			continue
		}
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
		if k == 4 {
			break
		}
	}
	check(text == 'r${round}', 1)
}
