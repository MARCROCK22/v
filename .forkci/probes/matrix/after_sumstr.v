module main


fn case_after_sumstr(round int) {
	v := Value('s${round}')
	{
		cb := fn [v] () int {
			return (v as string).len
		}
		check(cb() == 2, 1)
	}
	check((v as string).len == 2, 1)
}
