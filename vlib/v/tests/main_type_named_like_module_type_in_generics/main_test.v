import namelib
import otherlib

// https://github.com/vlang/v/issues/35222
// A main type named like a type in an imported module must keep its identity
// inside that module's generic functions, in the checker and in C codegen.
struct Json {
	x int
}

struct JGen {}

fn (g JGen) draw() !Json {
	return Json{7}
}

fn test_generic_fn_param_keeps_main_type_identity() {
	assert namelib.check[Json](namelib.Config[Json]{ n: 7 }) == 7
}

fn test_generic_interface_result_keeps_main_type_identity() {
	assert namelib.sample[Json](JGen{}).x == 7
}

fn test_generic_array_element_keeps_main_type_identity() {
	c := namelib.Config[Json]{
		list: [Json{3}]
	}
	assert c.index().x == 3
	assert c.index_local().x == 3
	assert c.iterate().x == 3
	assert c.forward().x == 3
	assert namelib.index_fn[Json](c).x == 3
	nested := namelib.Config[namelib.Config[Json]]{
		list: [c]
	}
	assert namelib.nested[Json](nested).x == 3
}

// https://github.com/vlang/v/issues/36118
struct Ban {
	n int
}

struct Kick {
	n int
}

struct Crate[T] {
	content T
}

// An alias named like one of namelib, and one of a type named like one of namelib.
type Label = int
type Banned = Ban

struct Good {
	reason string
}

fn (g Good) check() string {
	return g.reason
}

struct Parent {
	child  Ban
	second Kick
	list   []Ban
	opt    ?Ban
	table  map[string]Ban
	good   Good
	lib    namelib.Ban
	third  otherlib.Ban
}

fn test_captured_function_of_generic_closure_keeps_main_type() {
	mut seen := []string{}
	mut seen_ref := &seen
	namelib.collect([Ban{ n: 7 }], fn [mut seen_ref] (b Ban, s string) {
		seen_ref << '${b.n} ${s}'
	})
	namelib.collect([Kick{ n: 8 }], fn [mut seen_ref] (k Kick, s string) {
		seen_ref << '${k.n} ${s}'
	})
	namelib.collect([otherlib.Ban{ id: 9 }], fn [mut seen_ref] (b otherlib.Ban, s string) {
		seen_ref << '${b.id} ${s}'
	})
	namelib.collect([namelib.Ban{ reason: 'spam' }], fn [mut seen_ref] (b namelib.Ban, s string) {
		seen_ref << '${b.reason} ${s}'
	})
	assert seen == ['7 x', '8 x', '9 x', 'spam x']
}

fn test_captured_function_result_and_composed_arguments_keep_main_type() {
	assert namelib.later(Ban{ n: 1 }, fn (b Ban) Ban {
		return Ban{b.n + 1}
	})().n == 2
	assert namelib.later_composed(Ban{ n: 3 }, fn (b []Ban) int {
		return b[0].n
	}, fn (b ?Ban) int {
		return if ban := b { ban.n * 10 } else { 0 }
	}, fn (b &Ban) int {
		return b.n * 100
	}, fn (b map[string]Ban) int {
		return b['a'].n * 1000
	})() == 3333
	assert namelib.later_own(namelib.Ban{ reason: 'own' }, fn (b namelib.Ban) string {
		return b.reason
	})() == 'own'
}

fn test_comptime_interface_check_keeps_main_type() {
	parent := Parent{
		good: Good{'fine'}
		lib:  namelib.Ban{
			reason: 'spam'
		}
	}
	assert namelib.guards(parent) == 'child:none second:none list:none opt:none table:none good:guard:fine good:reasoned lib:guard:spam lib:reasoned lib:ban third:none'
	assert namelib.guard_or_reason(Ban{}) == 'none'
	assert namelib.guard_or_reason(Kick{}) == 'none'
	assert namelib.guard_or_reason(otherlib.Ban{}) == 'none'
	assert namelib.guard_or_reason(Label(1)) == 'none'
	assert namelib.guard_or_reason(Banned(Ban{})) == 'none'
	assert namelib.guard_or_reason(Crate[int]{}) == 'none'
	assert namelib.guard_or_reason(Good{'fine'}) == 'fine'
	assert namelib.guard_or_reason(namelib.Ban{ reason: 'spam' }) == 'spam'
	assert namelib.guard_or_reason(namelib.Kick{ reason: 'boot' }) == 'boot'
	assert namelib.guard_or_reason(namelib.Label(namelib.Ban{ reason: 'tag' })) == 'tag'
	assert namelib.guard_or_reason(namelib.Crate[int]{}) == 'crate'
}

fn test_comptime_type_check_keeps_main_type() {
	assert !namelib.is_ban(Ban{})
	assert namelib.is_ban(namelib.Ban{})
	assert !namelib.is_ban(otherlib.Ban{})
	assert !namelib.is_ban_list([Ban{}])
	assert namelib.is_ban_list([namelib.Ban{}])
}
