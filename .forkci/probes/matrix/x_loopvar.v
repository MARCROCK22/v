module main


fn case_x_loopvar(round int) {
	list := ['a${round}', 'b${round}']
	for x in list {
		cb := fn [x] () int {
			return x.len
		}
		check(cb() == 2, 1)
	}
	check(list[1] == 'b${round}', 1)
}
