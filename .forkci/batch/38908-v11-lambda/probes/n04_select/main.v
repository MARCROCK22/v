struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn (w W) name[U](_ U) string {
	return U.name
}

fn (w W) same[U](value U) U {
	return value
}

fn (w W) kind[T](_ T) string {
	return T.name
}

fn kind[T](_ T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn both[T, U](_ T, _ U) string {
	return T.name + ' ' + U.name
}

fn each[A, B](values []A, f fn (A) B) []B {
	mut out := []B{}
	for value in values {
		out << f(value)
	}
	return out
}

fn apply[T, R](value T, f fn (T) R) R {
	return f(value)
}

fn d_kind[T](_ W, x T) string {
	ch := chan T{cap: 1}
	ch <- x
	mut out := ''
	select {
		v := <-ch {
			out = kind(v)
		}
	}
	return out
}

fn d_list[T](_ W, x T) string {
	ch := chan []T{cap: 1}
	ch <- [x]
	mut out := ''
	select {
		v := <-ch {
			y := id(v)
			out = '${kind(v)} ${y}'
		}
	}
	return out
}

fn d_method[T](w W, x T) string {
	ch := chan T{cap: 1}
	ch <- x
	mut out := ''
	select {
		v := <-ch {
			out = w.name(v)
		}
	}
	return out
}

fn d_two[T](_ W, x T) string {
	ch := chan T{cap: 1}
	other := chan int{cap: 1}
	ch <- x
	mut out := ''
	select {
		v := <-other {
			out = 'other ' + kind(v)
		}
		v := <-ch {
			out = kind(v)
		}
	}
	return out
}

fn d_older[T](_ W, x T) string {
	v := [x]
	ch := chan T{cap: 1}
	ch <- x
	mut out := ''
	select {
		v := <-ch {
			out = kind(v)
		}
	}
	return '${out} ${kind(v)}'
}

fn d_parameter[T](_ W, ch chan T) string {
	mut out := ''
	select {
		v := <-ch {
			out = kind(v)
		}
		else {
			out = 'nothing'
		}
	}
	return out
}

fn d_assigned[T](_ W, x T) string {
	ch := chan T{cap: 1}
	ch <- x
	mut v := x
	select {
		v = <-ch {
			return kind(v)
		}
	}
	return ''
}

fn d_lambda[T](_ W, x T) string {
	ch := chan []T{cap: 1}
	ch <- [x]
	mut out := ''
	select {
		v := <-ch {
			out = v.map(|y| both(v, y)).join(' ')
		}
	}
	return out
}

fn main() {
	w := W{1}
	_ = w
	println('1 ' + d_kind(w, 1).str())
	println('2 ' + d_kind(w, 'a').str())
	println('3 ' + d_list(w, 1).str())
	println('4 ' + d_list(w, 'a').str())
	println('5 ' + d_method(w, 1.5).str())
	println('6 ' + d_two(w, 'a').str())
	println('7 ' + d_older(w, 'a').str())
	println('8 ' + d_parameter(w, chan int{cap: 1}).str())
	println('9 ' + d_assigned(w, 'a').str())
	println('10 ' + d_lambda(w, 'a').str())
}
