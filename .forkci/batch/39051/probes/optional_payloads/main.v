fn some() ?[]string {
	return ['a']
}

fn nothing() ?[]string {
	return none
}

fn good() ![]int {
	return [1]
}

fn bad() ![]int {
	return error('bad')
}

fn start_option(ok bool) thread ?[]string {
	if ok {
		return spawn some()
	}
	return spawn nothing()
}

fn start_result(ok bool) thread ![]int {
	if ok {
		return spawn good()
	}
	return spawn bad()
}

fn main() {
	a := start_option(true)
	println(a.wait() or { ['none'] })
	b := start_option(false)
	println(b.wait() or { ['none'] })
	c := start_result(true)
	println(c.wait() or { [0] })
	d := start_result(false)
	d.wait() or { println(err.msg()) }
}
