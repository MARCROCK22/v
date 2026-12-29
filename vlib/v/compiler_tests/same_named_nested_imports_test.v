import os
import v.tempname

fn test_each_module_resolves_a_bare_import_to_its_own_child() ! {
	directory := os.join_path(os.vtmp_dir(), 'nested_imports_${tempname.unique_token()}')
	os.mkdir_all(directory)!
	defer { os.rmdir_all(directory) or {} }
	os.write_file(os.join_path(directory, 'v.mod'), "Module { name: 'probe' }")!
	for name, value in {
		'west': 11
		'east': 21
	} {
		parent := os.join_path(directory, name)
		child := os.join_path(parent, 'leaf')
		os.mkdir_all(child)!
		os.write_file(os.join_path(parent, '${name}.v'), 'module ${name}\nimport leaf\npub fn tag() int { return leaf.tag() }\n')!
		os.write_file(os.join_path(child, 'leaf.v'), 'module leaf\npub fn tag() int { return ${value} }\n')!
	}
	main_path := os.join_path(directory, 'main.v')
	for imports in ['import west\nimport east', 'import east\nimport west'] {
		os.write_file(main_path, '${imports}\nfn main() { println(west.tag()); println(east.tag()) }\n')!
		result := os.exec([@VEXE, '-nocache', '-gc', 'none', 'run', main_path])
		assert result.exit_code == 0, result.output
		assert result.output.trim_space() == '11\n21'
	}
	os.write_file(main_path, 'import east.leaf as east_leaf\nimport west\nimport east\nfn main() { println(west.tag()); println(east.tag()); println(east_leaf.tag()) }\n')!
	for _ in 0 .. 2 {
		result := os.exec([@VEXE, '-gc', 'none', 'run', main_path])
		assert result.exit_code == 0, result.output
		assert result.output.trim_space() == '11\n21\n21'
	}
}

// `lib.app.zone` imports `lib.zone`, and both declare private symbols of the same names.
// The generic calls make the compiler annotate the lowered code again, where the types of
// the importing module must not be read through its own import (issue #35936).
fn test_a_module_keeps_its_own_types_apart_from_an_imported_module_of_its_name() ! {
	directory := os.join_path(os.vtmp_dir(), 'own_name_import_${tempname.unique_token()}')
	outer := os.join_path(directory, 'lib', 'zone')
	inner := os.join_path(directory, 'lib', 'app', 'zone')
	os.mkdir_all(outer)!
	os.mkdir_all(inner)!
	defer { os.rmdir_all(directory) or {} }
	os.write_file(os.join_path(directory, 'v.mod'), "Module { name: 'probe' }")!
	os.write_file(os.join_path(outer, 'zone.txt'), 'ab')!
	os.write_file(os.join_path(outer, 'zone.v'), "module zone

const text = \$embed_file('zone.txt').to_string()

pub const limit = 5

struct State {
mut:
	label  string
	number ?int
}

pub struct Shared {
pub mut:
	label string
	id    int
}

enum Mode {
	off
	slow
	fast
}

const state = &State{}

fn helper() string {
	return text
}

pub fn number() int {
	mut s := unsafe { state }
	return s.number or {
		s.number = helper().len
		helper().len
	}
}

pub fn shared_value() Shared {
	return Shared{'outer', int(Mode.fast)}
}
")!
	os.write_file(os.join_path(inner, 'zone.v'), "module zone

import lib.zone

pub const limit = 77

struct State {
mut:
	number ?int
	list   []int
}

pub struct Shared {
pub mut:
	total f64
	items []string
}

enum Mode {
	fast
	off
}

interface Reader {
	read_inner() int
}

fn (s State) read_inner() int {
	return s.list.len
}

const state = &State{}

fn helper() int {
	return 40
}

pub fn next() int {
	mut s := unsafe { state }
	return s.number or {
		n := zone.number() + 1
		s.number = n
		s.list << n
		s.list[0]
	}
}

pub fn containers() string {
	mut list := []State{len: 1}
	mut table := map[string][]State{}
	table['a'] = [State{}]
	mut fixed := [2]State{}
	mut mode := Mode.off
	x := list[0].number or {
		n := zone.number()
		list[0].list << n
		table['a'][0].list << n
		fixed[1].list << n
		mode = .fast
		reader := Reader(fixed[1])
		reader.read_inner() + helper()
	}
	return '\${x} \${list[0].list} \${table['a'][0].list} \${fixed[1].list} \${mode}'
}

pub fn both() string {
	mut own := Shared{
		total: 1.5
	}
	mut other := zone.shared_value()
	add := fn [mut own, mut other] () int {
		own.items << 'x'
		other.id++
		return own.items.len + other.id
	}
	return '\${add()} \${own.total} \${other.label} \${zone.limit + 1} \${limit}'
}

pub fn outer_shared() zone.Shared {
	return zone.shared_value()
}
")!
	test_path := os.join_path(inner, 'zone_test.v')
	os.write_file(test_path, 'module zone

fn same[T](value T) T {
	return value
}

fn test_next() {
	assert same(next()) == 3
}
')!
	main_path := os.join_path(directory, 'main.v')
	os.write_file(main_path, "module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(zone.next()))
	println(same(zone.containers()))
	println(same(zone.both()))
	mut outer := zone.outer_shared()
	rename := fn [mut outer] () string {
		outer.label += '!'
		return outer.label
	}
	println(same(rename()))
	mut changed := same(outer)
	changed.id++
	println(changed.id)
}
")!
	// The second build with the module cache reads what the first one stored.
	for flags in [['-nocache'], []string{}, []string{}] {
		mut arguments := [@VEXE, '-gc', 'none']
		arguments << flags
		mut test_arguments := arguments.clone()
		test_arguments << test_path
		test_result := os.exec(test_arguments)
		assert test_result.exit_code == 0, '${flags}: ${test_result.output}'
		arguments << ['run', main_path]
		result := os.exec(arguments)
		assert result.exit_code == 0, '${flags}: ${result.output}'
		assert result.output.trim_space().split_into_lines() == ['3', '41 [2] [2] [2] fast',
			'4 1.5 outer 6 77', 'outer!', '3'], '${flags}: ${result.output}'
	}
}
