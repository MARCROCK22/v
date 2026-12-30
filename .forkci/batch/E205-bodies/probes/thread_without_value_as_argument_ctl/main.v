struct Job[T] {
	handle T
}

fn job[T](handle T) Job[T] {
	return Job[T]{handle}
}

fn keep[T](x T) T {
	return x
}

fn quiet() {}

fn may_fail(fail bool) ! {
	if fail {
		return error('failed')
	}
}

fn may_stop(stop bool) ? {
	if stop {
		return none
	}
}

fn number() int {
	return 7
}

fn main() {
	a := keep(spawn quiet())
	a.wait()
	b := job(spawn may_fail(true))
	b.handle.wait() or { println(err) }
	c := keep(spawn may_stop(true))
	c.wait() or { println('stopped') }
	d := job(spawn number())
	println(d.handle.wait())
	list := keep([spawn number(), spawn number()])
	println(list.wait())
}
