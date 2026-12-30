module main


fn case_y_two(round int) {
	a := 'a${round}'
	b := 'b${round}'
	for _ in 0 .. 3 {
		cb := fn [a, b] () int {
			return a.len + b.len
		}
		check(cb() == 4, 1)
	}
	check(a + b == 'a${round}b${round}', 1)
}
