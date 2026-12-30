module main


fn case_x_loopvar_owned(round int) {
	list := ['a${round}'.to_owned(), 'b${round}'.to_owned()]
	for x in list {
		cb := fn [x] () int {
			return x.len
		}
		check(cb() == 2, 1)
	}
	check(list[1] == 'b${round}', 1)
}
