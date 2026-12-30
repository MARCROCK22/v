module mid

import value { Pair }

pub fn f() string {
	return '${Pair[int, string]{ a: 4, b: 'a', c: 6 }.a} ${Pair[int, string]{ a: 4, b: 'a', c: 6 }.b} ${Pair[int, string]{ a: 4, b: 'a', c: 6 }.c}'
}
