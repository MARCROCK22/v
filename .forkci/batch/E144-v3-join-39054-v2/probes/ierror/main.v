struct NotFound {
	Error
	path string
}

fn (e NotFound) msg() string {
	return 'not found: ${e.path}'
}

struct State {
mut:
	err ?IError
}

fn show(s State) string {
	if s.err != none {
		if s.err is NotFound {
			return 'path ${s.err.path}'
		}
		return s.err.msg()
	}
	return 'none'
}

fn by_match(e ?IError) string {
	if e != none {
		return match e {
			NotFound { 'path ${e.path}' }
			else { 'other ${e.msg()}' }
		}
	}
	return 'none'
}

fn main() {
	not_found := IError(NotFound{ path: '/x' })
	mut s := State{
		err: not_found
	}
	println(show(s))
	s.err = error('boom')
	println(show(s))
	println(by_match(not_found))
	println(by_match(error('boom')))
	println(show(State{}))
}
