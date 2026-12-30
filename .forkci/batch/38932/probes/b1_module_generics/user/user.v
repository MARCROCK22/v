module user

import generics

struct Impl {
	add int
}

fn (i Impl) name(x generics.Item) string {
	return 'user ${x.n + i.add}'
}

fn helper(x generics.Item) generics.Item {
	return generics.make(x.n + 100)
}

fn id(x generics.Item) generics.Item {
	return x
}

fn both(x generics.Item) (generics.Item, int) {
	return x, 1
}

pub fn run(n int) string {
	i := generics.Named(Impl{1})
	a, b := both(id(helper(generics.make(n))))
	return i.name(a) + '/${b}'
}

pub struct Keeper {
mut:
	items []generics.Item
}

pub fn (mut k Keeper) keep(x generics.Item) &generics.Item {
	k.items << x
	return &k.items[0]
}
