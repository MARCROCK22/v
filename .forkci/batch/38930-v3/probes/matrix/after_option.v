module main


fn case_after_option(round int) {
	v := ?string('o${round}')
	{
		cb := fn [v] () int {
			return (v or { "" }).len
		}
		check(cb() == 2, 1)
	}
	check((v or { "" }).len == 2, 1)
}
