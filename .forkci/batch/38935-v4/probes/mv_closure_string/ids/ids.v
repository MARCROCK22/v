module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub struct Box {
pub:
	by  map[string]Id
	all []Id
}

fn by() map[string]Id {
	return {
		'k': Id(2)
	}
}

fn list() []Id {
	return [Id(1)]
}

fn pair() [2]Id {
	return [Id(3), Id(4)]!
}

fn lists() map[string][]Id {
	return {
		'k': [Id(5)]
	}
}

fn maps() []map[string]Id {
	return [by()]
}

fn keyed() map[Id]int {
	return {
		Id(6): 7
	}
}

fn maybe() ?map[string]Id {
	return by()
}

fn wrap[T](x T) map[string]T {
	return {
		'w': x
	}
}

fn text_of(m map[string]Id) string {
	return m.str()
}

fn text_of_mut(mut m map[string]Id) string {
	m['n'] = Id(8)
	return m.str().trim_left('&')
}

pub fn generic[T](x T) {
	m := wrap(x)
	println(m.str())
	println('${m}')
}

pub fn show() {
	m := by()
	mut l := list()
	f := fn [m, mut l] () string {
		l << Id(9)
		return m.str() + l.str().trim_left('&')
	}
	println(f())
}
