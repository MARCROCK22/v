import os
import v.tempname

const config_module = '@[has_globals]
module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub fn (mut l Limits) grow() {
	l.size++
}

pub struct State {
pub mut:
	n int
}

pub fn (mut s State) bump() {
	s.n++
}

pub const limits = Limits{
	size:  1
	sides: [1, 2]
}
pub const sides = [1, 2]
pub const names = {
	"a": 1
}
pub const state = &State{}

pub __global counter = 1
'

// translate_program writes a program with a module `config` and translates it to C.
fn translate_program(main_source string, module_source string) os.Result {
	return translate_project({
		'main.v':          main_source
		'config/config.v': module_source
	})
}

// translate_project writes the files of a program, `path: source`, and translates it to C.
fn translate_project(files map[string]string) os.Result {
	dir := os.join_path(os.vtmp_dir(), 'v_imported_constant_${tempname.unique_token()}')
	os.mkdir_all(dir) or { panic(err) }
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

// errors_of returns the errors of a compiler output as `file.v:line: message`.
fn errors_of(output string) []string {
	mut errors := []string{}
	for line in output.split_into_lines() {
		location, message := line.split_once(': error: ') or { continue }
		errors << '${os.file_name(location.all_before_last(':'))}: ${message}'
	}
	return errors
}

fn test_mutating_methods_of_an_imported_constant_are_errors() {
	result := translate_program('module main

import config

fn main() {
	config.limits.grow()
	config.names.delete("a")
	config.names.clear()
}
', config_module)
	assert result.exit_code != 0, result.output
	assert errors_of(result.output) == [
		'main.v:6: cannot modify constant `config.limits`',
		'main.v:7: cannot modify constant `config.names`',
		'main.v:8: cannot modify constant `config.names`',
	], result.output
}

fn test_constant_of_an_import_alias_is_not_modified() {
	result := translate_program('module main

import config as cfg

fn main() {
	cfg.limits.size = 3
	cfg.state.n = 3
}
', config_module)
	assert result.exit_code != 0, result.output
	assert errors_of(result.output) == [
		'main.v:6: cannot modify constant `cfg.limits`',
		'main.v:7: cannot modify constant `cfg.state`',
	], result.output
}

fn test_constant_with_the_name_of_its_own_module_is_not_modified() {
	result := translate_program('module main

import config

fn main() {
	config.change()
}
', config_module + '
pub fn change() {
	config.limits.size = 3
}
')
	assert result.exit_code != 0, result.output
	errors := errors_of(result.output)
	assert errors.len == 1, result.output
	assert errors[0].ends_with(': cannot modify constant `config.limits`'), result.output
}

fn test_other_values_of_an_imported_module_can_be_modified() {
	result := translate_program('module main

import config

struct Box {
mut:
	size int
}

fn new_box() ?Box {
	return Box{}
}

fn main() {
	mut state := unsafe { config.state }
	state.n = 3
	config.state.bump()
	mut limits := config.limits
	limits.size = 3
	mut sides := config.sides.clone()
	sides << 3
	config.counter = 3
	config.counter++
	unsafe { config.limits.grow() }
	mut boxes := [Box{}]
	for mut config in boxes {
		config.size = 3
	}
	if mut config := new_box() {
		config.size = 3
		println(config.size)
	}
	println(state.n + limits.size + sides.len + boxes.len)
}
', config_module)
	assert result.exit_code == 0, result.output
	assert errors_of(result.output) == []string{}, result.output
}

fn test_references_of_an_import_alias_are_errors() {
	result := translate_program('module main

import config as cfg

fn main() {
	mut l := &cfg.limits
	r := &(cfg.names)
	unsafe {
		l.size = 3
	}
	println(r.len)
}
', config_module)
	assert result.exit_code != 0, result.output
	assert errors_of(result.output) == [
		'main.v:6: cannot have mutable reference to const `cfg.limits`',
		'main.v:6: `cfg.limits` is immutable, cannot have a mutable reference to it',
		'main.v:7: cannot have mutable reference to const `cfg.names`',
	], result.output
}

fn test_other_references_with_an_imported_module_are_accepted() {
	result := translate_program('module main

import config

struct Box {
mut:
	limits config.Limits
}

struct View {
	limits &config.Limits
}

fn read(limits &config.Limits) int {
	return limits.size
}

fn main() {
	view := View{
		limits: &config.limits
	}
	mut l := unsafe { &config.limits }
	mut count_ref := &config.counter
	unsafe {
		*count_ref = 3
	}
	mut count_refs := []&int{}
	count_refs << &config.counter
	mut boxes := [Box{}]
	for mut config in boxes {
		mut limits := &config.limits
		limits.size = 3
	}
	println(read(&config.limits) + view.limits.size + l.size + count_refs.len + boxes.len)
}
', config_module)
	assert result.exit_code == 0, result.output
	assert errors_of(result.output) == []string{}, result.output
}

fn test_global_is_not_a_constant_of_a_module_with_the_same_short_name() {
	result := translate_project({
		'v.mod':               "Module {\n\tname: 'same_short_name'\n}\n"
		'config/config.v':     '@[has_globals]
module config

pub __global counter = 1
pub __global sides = [1]

pub fn count() {
	config.counter++
}
'
		'app/config/config.v': 'module config

pub const counter = 7
pub const sides = [7]
'
		'main.v':              'module main

import config
import app.config as app_config

fn main() {
	config.counter = 3
	config.sides << 2
	config.count()
	println(config.counter + app_config.counter)
	println(config.sides.len + app_config.sides.len)
}
'
	})
	assert result.exit_code == 0, result.output
	assert errors_of(result.output) == []string{}, result.output
}

fn test_constant_is_not_a_global_of_a_module_with_the_same_short_name() {
	result := translate_project({
		'v.mod':               "Module {\n\tname: 'same_short_name'\n}\n"
		'config/config.v':     '@[has_globals]
module config

pub __global counter = 1
'
		'app/config/config.v': 'module config

pub const counter = 7
'
		'main.v':              'module main

import config
import app.config as app_config

fn main() {
	app_config.counter = 3
	println(config.counter + app_config.counter)
}
'
	})
	assert result.exit_code != 0, result.output
	assert errors_of(result.output) == ['main.v:7: cannot modify constant `app_config.counter`'], result.output
}

fn test_mut_argument_that_is_a_part_of_an_imported_constant_is_an_error() {
	result := translate_program('module main

import config
import config as cfg

fn fill(mut sides []int) {
	sides[0] = 3
}

fn main() {
	fill(mut config.limits.sides)
	fill(mut cfg.rows[0])
}
', config_module + '
pub const rows = [[1, 2], [3, 4]]
')
	assert result.exit_code != 0, result.output
	assert errors_of(result.output) == [
		'main.v:11: cannot modify constant `config.limits`',
		'main.v:12: cannot modify constant `cfg.rows`',
	], result.output
}

fn test_mut_argument_that_is_not_a_part_of_a_constant_is_accepted() {
	result := translate_program('module main

import config

struct Item {
mut:
	n     int
	sides []int
}

const items = [Item{
	sides: [1, 2]
}]

fn grow(mut item Item) {
	item.n++
}

fn fill(mut sides []int) {
	sides[0] = 3
}

fn change_local() {
	mut items := [Item{}]
	grow(mut items[0])
	println(items)
}

fn main() {
	change_local()
	mut copy := items.clone()
	grow(mut copy[0])
	mut limits := config.limits
	fill(mut limits.sides)
	fill(mut config.lists[0])
	for mut config in copy {
		fill(mut config.sides)
	}
	unsafe {
		grow(mut items[0])
		fill(mut config.limits.sides)
	}
	println(copy)
	println(limits)
}
', config_module + '
pub __global lists = [[1, 2], [3, 4]]
')
	assert result.exit_code == 0, result.output
	assert errors_of(result.output) == []string{}, result.output
}
