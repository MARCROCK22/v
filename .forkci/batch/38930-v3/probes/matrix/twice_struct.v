module main


fn case_twice_struct(round int) {
	v := Item{'n${round}', ['t${round}']}
	a := fn [v] () int {
		return v.name.len + v.tags[0].len
	}
	b := fn [v] () int {
		return v.name.len + v.tags[0].len
	}
	check(a() + b() == 2 * 4, 1)
}
