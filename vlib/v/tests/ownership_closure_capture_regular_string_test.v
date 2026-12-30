// vtest vflags: -ownership -gc none
// A closure frees what it captured. A string that the function does not own, such as an
// interpolation, stays usable after the capture and other closures can capture it too, so
// each closure needs its own copy (#38930).

type Text = string

fn check_loop(round int) {
	text := 'r${round}'
	for k in 0 .. 5 {
		cb := fn [text, k] () int {
			return text.len + k
		}
		assert cb() == 2 + k
	}
	assert text == 'r${round}'
}

fn test_capture_in_a_loop() {
	for round in 0 .. 9 {
		check_loop(round)
	}
}

// The addresses show a shared buffer even if the allocator does not notice the second free.
fn test_each_closure_has_its_own_copy() {
	n := 7
	text := 'r${n}'
	first := fn [text] () voidptr {
		return voidptr(text.str)
	}
	second := fn [text] () voidptr {
		return voidptr(text.str)
	}
	assert first() != voidptr(text.str)
	assert second() != voidptr(text.str)
	assert first() != second()
	assert first() == first()
	assert text == 'r7'
}

fn test_conditional_and_uncalled_closures() {
	n := 1
	text := 'r${n}'
	for k in 0 .. 6 {
		if k % 2 == 0 {
			continue
		}
		cb := fn [text] () int {
			return text.len
		}
		if k == 3 {
			assert cb() == 2
		}
	}
	assert text == 'r1'
}

fn param_lengths(text string) int {
	mut n := 0
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		n += cb()
	}
	return n
}

fn test_captured_parameter_stays_with_the_caller() {
	n := 2
	text := 'r${n}'
	assert param_lengths(text) == 6
	assert param_lengths(text) == 6
	assert text == 'r2'
}

fn make_getter(n int) fn () string {
	text := 'r${n}'
	return fn [text] () string {
		return 'got ${text}'
	}
}

fn call(f fn () int) int {
	return f()
}

fn test_closures_that_leave_the_loop() {
	n := 3
	text := 'r${n}'
	mut stored := []fn () int{}
	mut threads := []thread int{}
	for _ in 0 .. 3 {
		stored << fn [text] () int {
			return text.len
		}
		threads << spawn fn [text] () int {
			return text.len
		}()
		assert call(fn [text] () int {
			return text.len
		}) == 2
		assert call(|| text.len) == 2
	}
	mut total := 0
	for f in stored {
		total += f()
	}
	for t in threads {
		total += t.wait()
	}
	assert total == 12
	assert text == 'r3'
	getter := make_getter(n)
	assert getter() == 'got r3'
	assert getter() == 'got r3'
}

fn test_nested_closures() {
	n := 4
	text := 'r${n}'
	for _ in 0 .. 2 {
		outer := fn [text] () int {
			inner := fn [text] () int {
				return text.len
			}
			return inner() + inner()
		}
		assert outer() == 4
		assert outer() == 4
	}
	assert text == 'r4'
}

fn test_reassigned_after_the_capture() {
	n := 5
	mut text := 'r${n}'
	cb := fn [text] () string {
		return 'kept ${text}'
	}
	text = 'other${n}'
	assert cb() == 'kept r5'
	assert text == 'other5'
	for k in 0 .. 3 {
		in_loop := fn [text] () int {
			return text.len
		}
		text = 'q${k}'
		assert in_loop() == if k == 0 { 6 } else { 2 }
	}
	assert text == 'q2'
}

fn test_mut_capture_changes_only_its_copy() {
	n := 6
	mut text := 'r${n}'
	for _ in 0 .. 2 {
		cb := fn [mut text] () int {
			text += 'x'
			return text.len
		}
		assert cb() == 3
		assert cb() == 4
	}
	assert text == 'r6'
}

fn test_option_and_alias_of_a_string() {
	n := 8
	maybe := ?string('r${n}')
	text := Text('t${n}')
	for _ in 0 .. 3 {
		cb := fn [maybe, text] () int {
			value := maybe or { return -1 }
			return value.len + text.len
		}
		assert cb() == 4
	}
	assert maybe or { '' } == 'r8'
	assert text == 't8'
}
