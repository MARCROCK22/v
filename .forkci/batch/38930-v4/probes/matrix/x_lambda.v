module main


fn case_x_lambda(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		n := call(|| text.len)
		check(n == 2, 1)
	}
	check(text == 'r${round}', 1)
}
