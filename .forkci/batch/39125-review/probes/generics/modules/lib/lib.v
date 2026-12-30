module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub struct Box[T] {
pub:
	v T
}

pub fn (b Box[T]) show() string {
	$if T is int {
		return 'int ${b.v}'
	} $else $if T is string {
		return 'string ${b.v}'
	} $else {
		return 'other ${b.v}'
	}
}

pub fn make[T](v T) Box[T] {
	return Box[T]{
		v: v
	}
}

pub fn fields[T]() string {
	mut r := []string{}
	$for f in T.fields {
		r << f.name
	}
	return r.join(',')
}

pub fn adder(n int) fn (int) int {
	return fn [n] (x int) int {
		return x + n + helper()
	}
}

pub fn plain() string {
	return make('in').show()
}
