import os
import v.tempname

const unsupported_source_error = '`\$for` string source must use `split`, `split_any` or `fields` on a compile-time-known string'

// translate_program writes a program and translates it to C.
fn translate_program(source string) os.Result {
	return translate_project({
		'main.v': source
	})
}

// translate_project writes the files of a program, `path: source`, and translates it to C.
fn translate_project(files map[string]string) os.Result {
	dir := os.join_path(os.vtmp_dir(), 'v_comptime_for_source_${tempname.unique_token()}')
	os.mkdir(dir) or { panic(err) }
	defer {
		os.rmdir_all(dir) or {}
	}
	for name, source in files {
		path := os.join_path(dir, ...name.split('/'))
		os.mkdir_all(os.dir(path)) or { panic(err) }
		os.write_file(path, source) or { panic(err) }
	}
	return os.exec([@VEXE, '-b', 'c', '-nocolor', '-o', os.join_path(dir, 'program.c'), dir])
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

fn test_values_of_a_type_without_fields_are_errors() {
	result := translate_program('fn main() {
	\$for item in []string{} {
		println(item)
	}
	\$for item in map[string]int{} {
		println(item)
	}
}
')
	assert result.exit_code != 0, result.output
	for line_number, name in {
		2: '[]string'
		5: 'map[string]int'
	} {
		assert error_at(result.output, line_number) == 'iterating over .fields is supported only for structs and interfaces, and ${name} is neither', result.output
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

fn test_constants_of_imported_modules_are_errors() {
	declarations := 'pub struct Range {
pub:
	low int
}

pub struct Limits {
pub:
	inner Range
}

pub const limits = Limits{}
'
	result := translate_project({
		'v.mod':                      "Module {\n\tname: 'constant_sources'\n}\n"
		'config/config.v':            'module config\n\n' + declarations
		'defaults/defaults.v':        'module defaults\n\n' + declarations
		'server/settings/settings.v': 'module settings\n\n' + declarations
		'main.v':                     'module main

import config
import defaults as other
import server.settings

fn main() {
	\$for field in config.limits.fields {
		println(field.name)
	}
	\$for field in other.limits.fields {
		println(field.name)
	}
	\$for field in settings.limits.fields {
		println(field.name)
	}
	\$for field in other.limits.inner.fields {
		println(field.name)
	}
	\$for field in settings.Limits.fields {
		println(field.name)
	}
}
'
	})
	assert result.exit_code != 0, result.output
	for line_number, name in {
		8:  'config.limits'
		11: 'other.limits'
		14: 'settings.limits'
		17: 'other.limits.inner'
	} {
		assert error_at(result.output, line_number) == '\$for expects a type name or variable name to be used here, but ${name} is not a type or variable name', result.output
	}
	assert error_at(result.output, 20) == '', result.output
}

fn test_sources_that_are_neither_a_type_nor_a_variable_are_errors() {
	sources := [
		'settings.fields',
		'settings.methods',
		'settings.values',
		'settings.variants',
		'settings.params',
		'settings.attributes',
		'settings.inner.fields',
		'point.missing.fields',
		'line.start.missing.fields',
		'new_point.fields',
		'new_point.methods',
		'os.missing.fields',
		'os.missing.params',
		'os.getwd.fields',
	]
	mut lines := 'import os

struct Point {
	x int
}

struct Line {
	start Point
}

fn new_point() Point {
	return Point{}
}

fn main() {
	point := new_point()
	line := Line{}
'.split_into_lines()
	mut line_numbers := []int{cap: sources.len}
	for source in sources {
		lines << '\t\$for item in ${source} {'
		line_numbers << lines.len
		lines << '\t\tprintln(item.name)'
		lines << '\t}'
	}
	lines << '\tprintln(point)'
	lines << '\tprintln(line)'
	lines << '\tprintln(os.args)'
	lines << '}'
	result := translate_program(lines.join('\n') + '\n')
	assert result.exit_code != 0, result.output
	for i, source in sources {
		name := source.all_before_last('.')
		assert error_at(result.output, line_numbers[i]) == '\$for expects a type name or variable name to be used here, but ${name} is not a type or variable name', '${source}:\n${result.output}'
	}
}

fn test_unknown_source_in_a_generic_function_is_an_error() {
	result := translate_program('fn show[T](value T) {
	\$for field in settings.fields {
		println(field.name)
	}
	println(value)
}

fn show_values[T](value T) {
	\$for item in settings.values {
		println(item.name)
	}
	println(value)
}

fn show_variants[T](value T) {
	\$for variant in settings.variants {
		println(typeof(variant.typ).name)
	}
	println(value)
}

fn main() {
	show(1)
	show_values(1)
	show_variants(1)
}
')
	assert result.exit_code != 0, result.output
	for line_number in [2, 9, 16] {
		assert error_at(result.output, line_number) == '\$for expects a type name or variable name to be used here, but settings is not a type or variable name', result.output
	}
}

// A variable can have the name of a module that the file does not import, and its field the name
// of a function there. A variable can also come from a declaration or an `if` guard in the body of
// another loop.
fn test_variables_that_look_like_other_names_are_accepted() {
	result := translate_project({
		'v.mod':           "Module {\n\tname: 'variable_names'\n}\n"
		'config/config.v': 'module config

pub fn limits() int {
	return 3
}
'
		'other/other.v':   'module other

import config

pub fn value() int {
	return config.limits()
}
'
		'main.v':          'module main

import other

struct Limits {
	low int
}

struct Settings {
	limits Limits
}

fn pair(name string) (int, Limits) {
	return name.len, Limits{}
}

fn triple(name string) (int, Limits, Settings) {
	return name.len, Limits{}, Settings{}
}

fn find(name string) ?(int, Limits) {
	if name == "" {
		return none
	}
	return name.len, Limits{}
}

fn first(name string) ?Limits {
	if name == "" {
		return none
	}
	return Limits{}
}

fn (s Settings) low() int {
	return s.limits.low
}

fn show[T](config Settings, value T) {
	\$for field in config.limits.fields {
		println(field.name)
	}
	println(value)
}

fn main() {
	config := Settings{}
	\$for field in config.limits.fields {
		println(field.name)
	}
	\$for field in Settings.fields {
		_, limits := pair(field.name)
		\$for inner in limits.fields {
			println(inner.name)
		}
		_, middle, last := triple(field.name)
		\$for inner in middle.fields {
			println(inner.name)
		}
		\$for inner in last.limits.fields {
			println(inner.name)
		}
	}
	// The variables of an `if` guard only exist in its first branch.
	\$for field in Settings.fields {
		if _, found := find(field.name) {
			\$for inner in found.fields {
				println(inner.name)
			}
		}
		if _, found := find(field.name + "z") {
			println(found)
		} else if _, found := find(field.name) {
			println(found)
		} else {
			found := 3
			println(found)
		}
		if only := first(field.name) {
			println(only)
		}
		if only := first(field.name + "z") {
			println(only)
		}
		_, found := pair(field.name)
		println(found)
	}
	\$for method in Settings.methods {
		if _, found := find(method.name) {
			println(found)
		}
		if _, found := find(method.name + "z") {
			println(found)
		} else if _, found := find(method.name) {
			println(found)
		}
		found := method.name
		println(found)
	}
	println(config.low())
	show(config, 1)
	println(other.value())
}
'
	})
	assert result.exit_code == 0, result.output
	assert !result.output.contains('error:'), result.output
}

fn test_sources_that_name_a_variable_or_a_function_are_accepted() {
	result := translate_project({
		'v.mod':           "Module {\n\tname: 'variable_sources'\n}\n"
		'config/config.v': '@[has_globals]
module config

pub struct Limits {
pub:
	low int
}

pub __global active = Limits{}

pub fn describe(name string) string {
	return name
}
'
		'names/names.v':   'module names

pub fn shorten(name string) string {
	return name
}
'
		'main.v':          'module main

import config
import names { shorten }

struct Inner {
	n int
}

struct Base {
	inner Inner
}

struct Outer {
	Base
	limits config.Limits
}

type Shape = Inner | Outer

@[inline]
fn consume(count int, name string) {
	println(count.str() + name)
}

fn walk[T](value T) {
	\$for field in T.fields {
		\$for attr in field.attributes {
			println(attr.name)
		}
		println(field.name)
	}
	\$for field in value.fields {
		println(field.name)
	}
}

fn main() {
	outer := Outer{}
	shape := Shape(outer)
	handler := consume
	\$for field in outer.limits.fields {
		println(field.name)
	}
	\$for field in outer.inner.fields {
		println(field.name)
	}
	\$for field in config.active.fields {
		println(field.name)
	}
	\$for variant in shape.variants {
		println(typeof(variant.typ).name)
	}
	\$for method in Outer.methods {
		\$for param in method.params {
			println(param.name)
		}
	}
	\$for attr in consume.attributes {
		println(attr.name)
	}
	\$for param in handler.params {
		println(param.name)
	}
	\$for param in config.describe.params {
		println(param.name)
	}
	\$for param in shorten.params {
		println(param.name)
	}
	handler(1, "a")
	walk(outer)
	println(shape)
}
'
	})
	assert result.exit_code == 0, result.output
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
