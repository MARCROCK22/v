module main


fn case_z_lambda_returns(round int) {
	text := 'r${round}'
	for _ in 0 .. 2 {
		out := [1, 2].map(|n| text + n.str())
		check(out[1] == 'r${round}2', 1)
	}
	check(text == 'r${round}', 1)
}
