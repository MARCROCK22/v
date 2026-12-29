import lib
import other

// https://github.com/vlang/v/issues/34962
// The boxed generic instance is `lib.Bound[main.Ban]`, while the interface
// dispatch table spells the main type argument bare. The `_typ` of the boxed
// interface literal must still be found, or the first interface call panics.
struct Ban {}

struct Kick {
	n int
}

struct Free {
	n int
}

// An alias named like one of lib.
type Label = int

fn test_generic_box_of_main_type_named_like_lib_type() {
	mut r := lib.Registry{}
	r.add(Ban{})
	assert r.all[0].invoke() == 'invoked'
}

const bound = 'true false invoked match'

// https://github.com/vlang/v/issues/36118
// `Bound[T]` in a type test has to name the same instance as the box.
fn test_type_tests_of_a_fresh_box() {
	assert lib.tests(Free{}) == bound
	assert lib.tests(Ban{}) == bound
	assert lib.tests(Kick{}) == bound
	assert lib.tests(lib.Ban{}) == bound
	assert lib.tests(other.Ban{}) == bound
	assert lib.tests(Label(1)) == bound
}

fn test_type_tests_with_a_composed_argument() {
	assert lib.tests([Kick{}]) == bound
	assert lib.tests(?Kick(Kick{})) == bound
	assert lib.tests(&Kick{}) == bound
	assert lib.tests({
		'a': Kick{}
	}) == bound
}

fn test_type_tests_tell_homonyms_apart() {
	main_ban := lib.wrap(Ban{})
	assert lib.is_bound[Ban](main_ban)
	assert !lib.is_bound[lib.Ban](main_ban)
	assert !lib.is_bound[other.Ban](main_ban)
	assert !lib.is_bound[Kick](main_ban)
	lib_ban := lib.wrap(lib.Ban{})
	assert !lib.is_bound[Ban](lib_ban)
	assert lib.is_bound[lib.Ban](lib_ban)
	assert !lib.is_bound[other.Ban](lib_ban)
	other_ban := lib.wrap(other.Ban{})
	assert !lib.is_bound[Ban](other_ban)
	assert !lib.is_bound[lib.Ban](other_ban)
	assert lib.is_bound[other.Ban](other_ban)
}

fn test_as_cast_and_smartcast_keep_the_main_type() {
	assert lib.unwrap[Kick](lib.wrap(Kick{ n: 3 })).n == 3
	assert lib.unwrap[lib.Kick](lib.wrap(lib.Kick{ reason: 'r' })).reason == 'r'
	assert lib.unwrap[Label](lib.wrap(Label(7))) == 7
	assert lib.through_any(Kick{ n: 4 }).n == 4
	assert lib.cast_any(Kick{ n: 5 }).n == 5
	assert lib.cast_any(lib.Kick{ reason: 's' }).reason == 's'
}

// The name written in `lib` is the type of `lib`, also when main names its own instance.
fn test_type_named_in_the_module_is_its_own() {
	main_ban := lib.Invoker(lib.Bound[Ban]{})
	lib_ban := lib.wrap(lib.Ban{ reason: 'spam' })
	assert main_ban is lib.Bound[Ban]
	assert main_ban !is lib.Bound[lib.Ban]
	assert !lib.has_lib_ban(main_ban)
	assert lib.has_lib_ban(lib_ban)
	assert !lib.generic_has_lib_ban(main_ban, Ban{})
	assert lib.generic_has_lib_ban(lib_ban, Ban{})
	assert lib.match_lib_ban(main_ban) == 'other'
	assert lib.match_lib_ban(lib_ban) == 'spam'
}
