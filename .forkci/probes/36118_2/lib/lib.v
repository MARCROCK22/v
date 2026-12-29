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
