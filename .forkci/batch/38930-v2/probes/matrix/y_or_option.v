module main


fn case_y_or_option(round int) {
	text := ?string('r${round}')
	{
		cb := fn [text] () int {
			return (text or { '' }).len
		}
		check(cb() == 2, 1)
	}
	check((text or { '' }) == 'r${round}', 1)
}
