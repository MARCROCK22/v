module main


fn case_z_loopvar_mut(round int) {
	mut list := ['a${round}', 'b${round}']
	for mut x in list {
		cb := fn [x] () int {
			return x.len
		}
		check(cb() == 2, 1)
	}
	check(list[1] == 'b${round}', 1)
}
