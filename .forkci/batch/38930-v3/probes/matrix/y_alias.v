module main


fn case_y_alias(round int) {
	text := 'r${round}'
	other := text
	{
		cb := fn [other] () int {
			return other.len
		}
		check(cb() == 2, 1)
	}
	check(text == 'r${round}', 1)
}
