import calc
import tools as helper

fn inc(n int) int {
	return n + 1
}

fn describe(text string) string {
	return 'main ${text}'
}

fn again(n int) int {
	return n + 2
}

fn half(n int) int {
	return n + 3
}

fn halve(n int) int {
	return n + 4
}

fn plus(n int) int {
	return n + 5
}

fn checked(n int) int {
	return n + 6
}

fn is_big(n int) bool {
	return n < 100
}

fn pick[T](value T) string {
	return 'main ${value}'
}

fn test_module_calls_its_constants() {
	assert calc.run() == '1001 2 m 1003 5 1006 1007'
	assert calc.apply('x') == 'x 1001 2 m'
	assert calc.text_of(1) == '1001'
	assert calc.text_of(-1) == 'negative'
	assert calc.in_thread() == 1001
	assert calc.or_exit() == 1001
	assert calc.or_panic() == 1002
	assert calc.print_name() == '3 m'
}

fn test_module_uses_its_constants_as_values() {
	assert calc.values() == '1001 2 m 1003 [1004, 1005] [600]'
}

fn test_main_calls_constants_of_the_module() {
	assert calc.half(10) == 5
	assert calc.plus(6) == 1006
}

fn test_main_calls_its_own_functions() {
	assert inc(1) == 2
	assert describe('a') == 'main a'
	assert again(1) == 3
	assert half(1) == 4
	assert halve(1) == 5
	assert plus(1) == 6
	assert checked(1) == 7
	assert is_big(1)
	assert pick(1) == 'main 1'
	assert pick('a') == 'main a'
	assert helper.plus(1) == 2
}
