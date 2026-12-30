module main


fn case_z_shared(round int) {
	shared item := Item{'n${round}', []}
	for _ in 0 .. 3 {
		cb := fn [shared item] () int {
			return rlock item {
				item.name.len
			}
		}
		check(cb() == 2, 1)
	}
}
