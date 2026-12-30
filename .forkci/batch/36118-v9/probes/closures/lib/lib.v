module lib

pub struct Ban {
pub:
	reason string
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

pub fn plain[T](v T) fn () T {
	return fn [v] [T]() T {
		w := v
		return w
	}
}

pub fn arr[T](v []T) fn () T {
	return fn [v] [T]() T {
		w := v[0]
		return w
	}
}

pub fn ret[T](v T, make fn (T) T) fn () T {
	return fn [v, make] [T]() T {
		return make(v)
	}
}

pub fn opt[T](v T, f fn (?T) bool) fn () bool {
	return fn [v, f] [T]() bool {
		return f(v)
	}
}

pub fn list[T](v T, f fn ([]T) int) fn () int {
	return fn [v, f] [T]() int {
		return f([v])
	}
}

pub fn mapf[T](v T, f fn (map[string]T) int) fn () int {
	return fn [v, f] [T]() int {
		return f({
			'a': v
		})
	}
}

pub fn ptr[T](v &T, f fn (&T) int) fn () int {
	return fn [v, f] [T]() int {
		return f(v)
	}
}

pub fn own(b Ban, f fn (Ban) string) fn () string {
	return fn [b, f] () string {
		return f(b)
	}
}
