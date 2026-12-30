module user

import unknowns

struct Impl {
	add int
}

fn (i Impl) name(x unknowns.Item) string {
	return 'user ${x.n + i.add}'
}

fn helper(x unknowns.Item) unknowns.Item {
	return unknowns.make(x.n + 100)
}

fn id(x unknowns.Item) unknowns.Item {
	return x
}

fn both(x unknowns.Item) (unknowns.Item, int) {
	return x, 1
}

pub fn run(n int) string {
	i := unknowns.Named(Impl{1})
	a, b := both(id(helper(unknowns.make(n))))
	return i.name(a) + '/${b}'
}

pub struct Keeper {
mut:
	items []unknowns.Item
}

pub fn (mut k Keeper) keep(x unknowns.Item) &unknowns.Item {
	k.items << x
	return &k.items[0]
}
