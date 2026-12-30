module outer

import lib

pub struct Ban {
pub:
	id int
}

pub fn is_form[T](v T) string {
	i := lib.Invoker(lib.Bound[T]{
		proto: v
	})
	return '${i is lib.Bound[T]} ${i is lib.Bound[lib.Ban]} ${i.invoke()}'
}
