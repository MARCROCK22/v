module main


fn case_after_sumitem(round int) {
	v := Value(Item{'n${round}', ['t']})
	{
		cb := fn [v] () int {
			return (v as Item).name.len
		}
		check(cb() == 2, 1)
	}
	check((v as Item).name.len == 2, 1)
}
