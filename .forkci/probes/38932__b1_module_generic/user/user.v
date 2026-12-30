module user

import generic

struct Impl {
	add int
}

fn (i Impl) name(x generic.Item) string {
	return 'user ${x.n + i.add}'
}

fn helper(x generic.Item) generic.Item {
	return generic.make(x.n + 100)
}

fn id(x generic.Item) generic.Item {
	return x
}

fn both(x generic.Item) (generic.Item, int) {
	return x, 1
}

pub fn run(n int) string {
	i := generic.Named(Impl{1})
	a, b := both(id(helper(generic.make(n))))
	return i.name(a) + '/${b}'
}

pub struct Keeper {
mut:
	items []generic.Item
}

pub fn (mut k Keeper) keep(x generic.Item) &generic.Item {
	k.items << x
	return &k.items[0]
}
