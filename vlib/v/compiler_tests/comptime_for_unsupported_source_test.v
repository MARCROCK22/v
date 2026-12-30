import os
import v.tempname

const unsupported_source_error = '`\$for` string source must use `split`, `split_any` or `fields` on a compile-time-known string'

// translate_program writes a program and translates it to C.
fn translate_program(source string) os.Result {
	dir := os.join_path(os.vtmp_dir(), 'v_comptime_for_source_${tempname.unique_token()}')
	os.mkdir(dir) or { panic(err) }
	defer {
		os.rmdir_all(dir) or {}
	}
	path := os.join_path(dir, 'main.v')
	os.write_file(path, source) or { panic(err) }
	return os.exec([@VEXE, '-b', 'c', '-nocolor', '-o', os.join_path(dir, 'program.c'), path])
}

// error_at returns the message of the error on a line of `main.v`.
fn error_at(output string, line_number int) string {
	for line in output.split_into_lines() {
		location, message := line.split_once(': error: ') or { continue }
		if location.all_before_last(':').ends_with('main.v:${line_number}') {
			return message
		}
	}
	return ''
}

fn test_unsupported_sources_are_errors() {
	sources := [
		"['a', 'b']",
		'[1, 2]!',
		"{'a': 1}",
		'map[string]int{}',
		'0 .. 3',
		"'abc'",
		'12',
		'true',
		'1 + 2',
		"(['a', 'b'])",
		'(names)',
		'names[0]',
		'names[..1]',
		'names + names',
		'names[0].fields',
		'(Point).fields',
		'new_point().fields',
	]
	mut lines := "struct Point {
	x int
}

fn new_point() Point {
	return Point{}
}

fn main() {
	names := ['a', 'b']
".split_into_lines()
	mut line_numbers := []int{cap: sources.len}
	for source in sources {
		lines << '\t\$for item in ${source} {'
		line_numbers << lines.len
		lines << '\t\tprintln(item)'
		lines << '\t}'
	}
	lines << '\tprintln(names)'
	lines << '}'
	result := translate_program(lines.join('\n') + '\n')
	assert result.exit_code != 0, result.output
	for i, source in sources {
		assert error_at(result.output, line_numbers[i]) == unsupported_source_error, '${source}:\n${result.output}'
	}
}

fn test_unsupported_source_in_a_generic_function_is_an_error() {
	result := translate_program("fn show[T](value T) {
	\$for name in ['a', 'b'] {
		println('\${name} \${value}')
	}
}

fn main() {
	show(1)
}
")
	assert result.exit_code != 0, result.output
	assert error_at(result.output, 2) == unsupported_source_error, result.output
}

fn test_constant_sources_are_errors() {
	result := translate_program("struct Point {
	x int
}

const names = ['a', 'b']
const point = Point{}

fn main() {
	\$for name in names {
		println(name)
	}
	\$for field in point.fields {
		println(field.name)
	}
	println(names)
	println(point)
}
")
	assert result.exit_code != 0, result.output
	for line_number, name in {
		9:  'names'
		12: 'point'
	} {
		assert error_at(result.output, line_number) == '\$for expects a type name or variable name to be used here, but ${name} is not a type or variable name', result.output
	}
}

fn test_supported_sources_are_accepted() {
	result := translate_program("struct Inner {
	n int
}

struct Outer {
	inner Inner
}

enum Color {
	red
	green
}

const words = 'a b'

fn main() {
	outer := Outer{}
	\$for field in Outer.fields {
		println(field.name)
	}
	\$for field in outer.inner.fields {
		println(field.name)
	}
	\$for value in Color.values {
		println(value.name)
	}
	\$for word in 'a b'.fields() {
		println(word)
	}
	\$for word in words.split(' ') {
		println(word)
	}
	println(outer)
}
")
	assert result.exit_code == 0, result.output
}
