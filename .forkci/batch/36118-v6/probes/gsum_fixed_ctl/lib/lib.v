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

pub type Maybe[T] = Bound[[2]T] | Free

pub fn gen_it[T](v T, f fn (T) T) string {
	_ = f
	m := Maybe[T](Bound[[2]T]{
		proto: [v, v]!
	})
	n := Maybe[T](Free{})
	return '${m is Bound[[2]T]} ${n is Bound[[2]T]}'
}
