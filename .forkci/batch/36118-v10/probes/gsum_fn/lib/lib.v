module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub type Maybe[T] = Bound[fn (T) T] | Free

pub fn gen_it[T](v T, f fn (T) T) string {
	_ = f
	m := Maybe[T](Bound[fn (T) T]{
		proto: f
	})
	n := Maybe[T](Free{})
	return '${m is Bound[fn (T) T]} ${n is Bound[fn (T) T]}'
}
