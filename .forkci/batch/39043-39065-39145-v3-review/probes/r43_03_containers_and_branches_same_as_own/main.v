import config

struct Holder {
mut:
	l &config.Limits
}

struct Wrap {
mut:
	h Holder
}

fn read(l &config.Limits) int {
	return l.size
}

fn f1() {
	mut refs := []&config.Limits{}
	refs << &config.limits
	refs[0].size = 3
}

fn f2() {
	mut refs := [&config.Limits{}]
	refs[0] = &config.limits
	refs[0].size = 3
}

fn f3() {
	mut refs := [&config.limits]
	refs[0].size = 3
}

fn f4() {
	mut table := map[string]&config.Limits{}
	table['a'] = &config.limits
	println(table.len)
}

fn f5() {
	mut l := if config.sides.len > 1 { &config.limits } else { &config.spare }
	l.size = 3
}

fn f6() {
	mut l := match config.sides.len {
		1 { &config.limits }
		else { &config.spare }
	}
	l.size = 3
}

fn f7() {
	mut refs := []&config.Limits{}
	refs << [&config.limits]
	println(refs.len)
}

fn f8() {
	mut all := []&[]int{}
	all << &config.sides
	println(all.len)
}

fn main() {
	f1()
	f2()
	f3()
	f4()
	f5()
	f6()
	f7()
	f8()
}
