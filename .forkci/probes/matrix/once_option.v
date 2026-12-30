module main


fn case_once_option(round int) {
	v := ?string('o${round}')
	cb := fn [v] () int {
		return (v or { "" }).len
	}
	check(cb() == 2, 1)
}
