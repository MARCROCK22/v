module main


fn case_x_immediate(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		n := fn [text] () int {
			return text.len
		}()
		check(n == 2, 1)
	}
	check(text == 'r${round}', 1)
}
