module main

import a.shape as inner
import shape
import sites

const own = 5

$if shape.limit == 3 {
	const declared = 'then'
} $else {
	const declared = 'else'
}

$if !shape.on || shape.ratio >= 2.5 {
	fn selected() string {
		return 'then'
	}
} $else {
	fn selected() string {
		return 'else'
	}
}

fn test_every_operator_reads_the_imported_constant() {
	mut seen := []string{}
	$if own == 5 {
		seen << 'own'
	}
	$if shape.size == 5 {
		seen << '=='
	}
	$if 5 != shape.size {
		seen << 'wrong !='
	}
	$if shape.size > 4 && shape.size >= 5 && shape.size < 6 && shape.size <= 5 {
		seen << 'order'
	}
	$if shape.on {
		seen << 'bool'
	}
	$if !shape.on {
		seen << 'wrong !'
	}
	$if shape.name == 'x' {
		seen << 'string'
	}
	$if shape.ratio == 1.5 {
		seen << 'float'
	}
	$if shape.letter == `a` {
		seen << 'rune'
	}
	$if own == 6 || shape.size == 5 {
		seen << '||'
	}
	$if shape.Num is int && shape.size == 5 {
		seen << 'type test'
	}
	assert seen == ['own', '==', 'order', 'bool', 'string', 'float', 'rune', '||', 'type test']
}

fn test_else_if_match_and_expression() {
	mut seen := []string{}
	$if shape.size == 6 {
		seen << 'wrong then'
	} $else $if shape.size == 5 {
		seen << 'else if'
	} $else {
		seen << 'wrong else'
	}
	$match shape.size {
		4 {
			seen << 'wrong 4'
		}
		5 {
			seen << 'match 5'
		}
		$else {
			seen << 'wrong match'
		}
	}
	$match shape.name {
		'y' {
			seen << 'wrong y'
		}
		'x' {
			seen << 'match x'
		}
		$else {
			seen << 'wrong match'
		}
	}
	assert seen == ['else if', 'match 5', 'match x']
	value := $if shape.size == 5 { 'text' } $else { 0 }
	assert value.len == 4
}

fn generic[T]() string {
	mut seen := 'neither'
	$if T is int && shape.size == 5 {
		seen = 'int'
	} $else $if T is string && inner.size == 7 {
		seen = 'string'
	}
	return seen
}

fn test_generic_function() {
	assert generic[int]() == 'int'
	assert generic[string]() == 'string'
	assert generic[bool]() == 'neither'
}

fn test_declarations() {
	assert declared == 'then'
	assert selected() == 'else'
}

fn test_modules_with_the_same_last_name() {
	mut seen := []string{}
	$if inner.size == 7 {
		seen << 'inner'
	}
	$if inner.size == shape.size {
		seen << 'wrong size'
	}
	$if inner.name == 'nested' && shape.name != 'nested' {
		seen << 'name'
	}
	assert seen == ['inner', 'name']
}

// The runtime of closures is an import that the compiler adds in between the modules.
fn test_closure() {
	base := own
	add := fn [base] (n int) int {
		mut sum := n
		$if shape.size == 5 {
			sum += base
		}
		return sum
	}
	assert add(2) == 7
}

fn test_constant_of_another_file_named_like_the_module() {
	assert sites.imported_module() == ['is', '==', 'len']
	assert sites.own_constant() == 45
}
