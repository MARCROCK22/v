module namelib

pub struct Config[T] {
pub:
	n    int
	list []T
}

pub fn check[T](cfg Config[T]) int {
	return run[T](cfg)
}

fn run[T](cfg Config[T]) int {
	return cfg.n
}

pub interface Gen[T] {
	draw() !T
}

pub fn sample[T](g Gen[T]) T {
	return g.draw() or { panic(err) }
}

pub fn (c Config[T]) index() T {
	return c.list[0]
}

pub fn (c Config[T]) index_local() T {
	x := c.list[0]
	return x
}

pub fn (c Config[T]) iterate() T {
	for x in c.list {
		return x
	}
	panic('empty list')
}

pub fn (c Config[T]) forward() T {
	return c.index()
}

pub fn index_fn[T](c Config[T]) T {
	return c.list[0]
}

pub fn nested[T](c Config[Config[T]]) T {
	return nested_index[T](c)
}

fn nested_index[T](c Config[Config[T]]) T {
	return c.list[0].list[0]
}

struct Json {}

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return b.reason
}

pub struct Kick {
pub:
	reason string
}

pub type Label = Ban

pub struct Crate[T] {
pub:
	content T
}

pub fn (c Crate[T]) check() string {
	return 'crate'
}

fn drain[T](values []T, each fn (T)) {
	for value in values {
		each(value)
	}
}

pub fn collect[T](values []T, each fn (T, string)) {
	drain(values, fn [each] [T](value T) {
		each(value, 'x')
	})
}

pub fn later[T](value T, change fn (T) T) fn () T {
	return fn [value, change] [T]() T {
		return change(value)
	}
}

pub fn later_composed[T](value T, list fn ([]T) int, opt fn (?T) int, ptr fn (&T) int, table fn (map[string]T) int) fn () int {
	return fn [value, list, opt, ptr, table] [T]() int {
		return list([value]) + opt(value) + ptr(&value) + table({
			'a': value
		})
	}
}

pub fn later_own(ban Ban, show fn (Ban) string) fn () string {
	return fn [ban, show] () string {
		return show(ban)
	}
}

pub interface Guard {
	check() string
}

pub interface Reasoned {
	reason string
}

fn run_guard[G Guard](g G) string {
	return g.check()
}

// guards lists the interfaces that each field type of `T` implements.
pub fn guards[T](parent T) string {
	mut out := []string{}
	$for field in T.fields {
		$if field.typ is Guard {
			reason := run_guard(parent.$(field.name))
			out << '${field.name}:guard:${reason}'
		}
		$if field.typ is Reasoned {
			out << '${field.name}:reasoned'
		}
		$if field.typ !is Guard {
			out << '${field.name}:none'
		}
		$if field.typ is Ban {
			out << '${field.name}:ban'
		}
	}
	return out.join(' ')
}

pub fn guard_or_reason[T](value T) string {
	$if T is Guard {
		return value.check()
	} $else $if T is Reasoned {
		return value.reason
	} $else {
		return 'none'
	}
}

pub fn is_ban[T](_ T) bool {
	$if T is Ban {
		return true
	}
	return false
}

pub fn is_ban_list[T](_ T) bool {
	$if T is []Ban {
		return true
	}
	return false
}
