module main


fn case_twice_sumitem(round int) {
	v := Value(Item{'n${round}', ['t']})
	a := fn [v] () int {
		return (v as Item).name.len
	}
	b := fn [v] () int {
		return (v as Item).name.len
	}
	check(a() + b() == 2 * 2, 1)
}
