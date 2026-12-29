module lib

pub struct Item {
pub:
	id int
}

fn apply[A, B](f fn (A) B, x A) B {
	return f(x)
}

pub fn twice[T](x T) []T {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	return pair[T](x)
}

pub fn named[T](x T) map[string]T {
	one := fn [T](x T) map[string]T {
		return {
			'a': x
		}
	}
	return one[T](x)
}

pub fn passed[T](x T) []T {
	pair := fn [T](x T) []T {
		return [x]
	}
	return apply(pair, x)
}

pub fn same[T](x T) T {
	one := fn [T](x T) T {
		return x
	}
	return apply(one, one(x))
}

pub fn own() Item {
	return Item{7}
}

pub fn mixed[T](x T) (Item, []T) {
	f := fn [T](i Item, x T) (Item, []T) {
		return i, [x]
	}
	return f[T](Item{8}, x)
}
