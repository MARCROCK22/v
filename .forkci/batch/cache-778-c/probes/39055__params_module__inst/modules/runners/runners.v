module runners

fn same[T](value T) T {
	return value
}
@[params]
pub struct Options {
pub:
	text string = same('options')
}

pub interface Runner {
	run(o Options) string
}
