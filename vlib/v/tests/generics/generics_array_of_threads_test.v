fn async_map[T](arr []T, func fn (T) T) []T {
	mut threads := []thread T{}
	for element in arr {
		threads << spawn func(element)
	}
	return threads.wait()
}

fn test_generic_array_of_threads() {
	arr1 := [1, 2, 3, 4]
	results1 := async_map(arr1, fn (a int) int {
		return -a
	})
	println(results1)
	assert results1 == [-1, -2, -3, -4]

	arr2 := [1.0, 2.0, 3.0, 4.0]
	results2 := async_map(arr2, fn (a f64) f64 {
		return -a
	})
	println(results2)
	assert results2 == [-1.0, -2.0, -3.0, -4.0]
}

// Regression test, sibling of https://github.com/vlang/v/issues/30842
//
// A generic fn with a `thread T` parameter, called without explicit type
// arguments, was rejected by the checker (`cannot use thread string as
// thread T`): `T` was not inferred from the thread handle's payload type,
// and the transformer/cgen unifiers had no `thread` arm either.

struct Msg {
	text string
}

fn wait_it[T](t thread T) T {
	return t.wait()
}

fn payload_default[T](_t thread T) T {
	return T{}
}

fn work_string() string {
	return 'w'
}

fn work_int(n int) int {
	return n * 2
}

fn work_msg(text string) Msg {
	return Msg{
		text: text
	}
}

fn test_implicit_thread_string() {
	t := spawn work_string()
	assert wait_it(t) == 'w'
}

fn test_implicit_thread_int() {
	t := spawn work_int(21)
	assert wait_it(t) == 42
	assert payload_default(spawn work_int(1)) == 0
}

fn test_implicit_thread_struct_payload() {
	t := spawn work_msg('hello')
	m := wait_it(t)
	assert m.text == 'hello'
	assert payload_default(spawn work_msg('x')).text == ''
}

fn test_explicit_thread_still_works() {
	t := spawn work_string()
	assert wait_it[string](t) == 'w'
}

// `thread []T` was a type that is never resolved, so `t.wait()` had no type if
// `t` was the thread of a function value.
struct Wrapped[T] {
	item T
}

fn wait_for_local_closure[T](x T) string {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	r := t.wait()
	u := spawn f(x)
	return '${r} ${r.len} ${u.wait()}'
}

fn wait_for_parameter[T](f fn (T) []T, x T) string {
	t := spawn f(x)
	return '${t.wait()}'
}

fn wait_and_index[T](x T) string {
	f := fn [T](x T) []Wrapped[T] {
		w := Wrapped[T]{
			item: x
		}
		return [w]
	}
	t := spawn f(x)
	return '${t.wait()[0].item}'
}

fn wait_for_a_literal[T](x T) string {
	f := fn [T](x T) []T {
		return [x, x]
	}
	threads := [spawn f(x), spawn f(x)]
	return '${threads.wait()}'
}

fn test_thread_of_a_function_value_that_returns_an_array() {
	assert wait_for_a_literal(1) == '[[1, 1], [1, 1]]'
	assert wait_for_a_literal('s') == "[['s', 's'], ['s', 's']]"
	assert wait_for_local_closure(1) == '[1, 1] 2 [1, 1]'
	assert wait_for_local_closure('s') == "['s', 's'] 2 ['s', 's']"
	assert wait_for_parameter(fn (x int) []int {
		return [x]
	}, 3) == '[3]'
	assert wait_for_parameter(fn (x string) []string {
		return [x]
	}, 't') == "['t']"
	assert wait_and_index(4) == '4'
	assert wait_and_index('u') == 'u'
}
