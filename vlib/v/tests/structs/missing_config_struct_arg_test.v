import omitted_config_mod

@[params]
struct Foo {
	x int
}

fn foo(f Foo) int {
	return f.x
}

@[params]
struct Bar {
	x int
	y int = 1234
}

fn bar(b Bar) Bar {
	return b
}

fn test_missing_config_struct_arg() {
	assert foo() == 0
	assert bar() == Bar{
		x: 0
		y: 1234
	}
}

// The compiler panicked if a local of the caller had the name of a function that a default calls.
fn test_missing_config_struct_arg_with_local_named_like_function_of_default() {
	other := 98
	first_size := 99
	assert omitted_config_mod.draw() == 3
	assert omitted_config_mod.Pen{}.draw() == 3
	assert other + first_size == 197
}

fn draw_with(first_size int) int {
	return omitted_config_mod.draw() + first_size
}

fn test_missing_config_struct_arg_with_parameter_named_like_function_of_default() {
	assert draw_with(10) == 13
}
