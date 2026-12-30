module mid

import value { Box }

pub fn two[T](v T) (Box[T], []Box[T]) {
	return Box[T]{ v: v }, [Box[T]{ v: v }]
}
