struct Foo {
mut:
	field1 thread !int
	field2 thread ?int
	field3 thread (int, int)
}

fn Foo.new() Foo {
	mut foo := Foo{
		field1: spawn get_error()
		field2: spawn get_none()
		field3: spawn get_multi_returns()
	}
	return foo
}

fn (mut foo Foo) bar() {
	if _ := foo.field1.wait() {
		assert false
	}
	if _ := foo.field2.wait() {
		assert false
	}
	a, b := foo.field3.wait()
	assert a == 1 && b == 2
}

fn get_error() !int {
	return error('error')
}

fn get_none() ?int {
	return none
}

fn get_multi_returns() (int, int) {
	return 1, 2
}

fn test_main() {
	mut foo := Foo.new()
	foo.bar()
}

fn test_arrays_of_threads_with_multi_returns() {
	mut threads := []thread (int, int){}
	for _ in 0 .. 2 {
		threads << spawn get_multi_returns()
	}
	for thr in threads {
		a, b := thr.wait()
		assert a == 1 && b == 2
	}

	mut fixed_threads := [2]thread (int, int){}
	for i in 0 .. fixed_threads.len {
		fixed_threads[i] = spawn get_multi_returns()
	}
	for thr in fixed_threads {
		a, b := thr.wait()
		assert a == 1 && b == 2
	}
}

fn test_anon_fn_statement_returning_thread_with_multi_returns() {
	fn () thread (int, int) {
		return spawn get_multi_returns()
	}().wait()
	a, b := fn (x int) thread (int, int) {
		return spawn get_multi_returns()
	}(1).wait()
	assert a == 1 && b == 2
}

fn get_strings() []string {
	return ['a', 'b']
}

fn get_counts() map[string]int {
	return {
		'a': 1
	}
}

fn start_strings() thread []string {
	return spawn get_strings()
}

fn start_counts() thread map[string]int {
	return spawn get_counts()
}

fn twice[T](x T) []T {
	return [x, x]
}

fn start_twice[T](x T) thread []T {
	return spawn twice[T](x)
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

struct ThreadsOfContainers {
	strings thread []string
	counts  thread map[string]int
}

fn test_threads_with_arrays_and_maps() {
	t := start_strings()
	strings := t.wait()
	assert strings == ['a', 'b']
	c := start_counts()
	counts := c.wait()
	assert counts['a'] == 1
	threads := ThreadsOfContainers{
		strings: start_strings()
		counts:  start_counts()
	}
	field_strings := threads.strings.wait()
	assert field_strings == ['a', 'b']
	field_counts := threads.counts.wait()
	assert field_counts['a'] == 1
}

fn test_threads_with_arrays_in_generic_functions() {
	strings := wait_for(start_strings())
	assert strings == ['a', 'b']
	numbers := wait_for(start_twice(3))
	assert numbers == [3, 3]
	t := start_twice('c')
	texts := t.wait()
	assert texts == ['c', 'c']
}
