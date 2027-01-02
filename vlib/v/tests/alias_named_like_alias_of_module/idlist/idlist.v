module idlist

pub type Id = int

pub fn (i Id) str() string {
	return 'idlist(${int(i)})'
}

pub struct Item {
	n int
}

pub fn (i Item) str() string {
	return 'idlist item ${i.n}'
}

// Plain has no `str` method, but `main` has a struct of this name with one.
pub struct Plain {
	n int
}

pub struct Box {
pub:
	list    []Id
	by_name map[string]Id
	pair    [2]Id
}

pub fn box() Box {
	return Box{
		list:    list()
		by_name: by_name()
		pair:    [Id(3), Id(4)]!
	}
}

fn list() []Id {
	return [Id(1)]
}

fn by_name() map[string]Id {
	return {
		'k': Id(2)
	}
}

pub fn items() map[string]Item {
	return {
		'k': Item{5}
	}
}

pub fn plain() Plain {
	return Plain{6}
}

pub fn plain_items() map[string]Plain {
	return {
		'k': plain()
	}
}

pub fn texts_of_calls() []string {
	return ['${list()}', list().str(), '${by_name()}', by_name().str()]
}

pub fn texts_of_variables() []string {
	ids := list()
	named := by_name()
	return ['${ids}', ids.str(), '${named}', named.str()]
}

pub fn public_list() []Id {
	return list()
}

// `main` has an alias `Count` with a `str` method.
pub struct Count {
	n int
}

pub struct Base {
	n int
}

// `main` has a struct `Embedding` with a `str` method.
pub struct Embedding {
	Base
}

// `main` has a sum type `Any` with a `str` method.
pub type Any = Plain | int

pub struct Holder {
	count Count
	plain Plain
	any   Any
	more  Any
}

// The types with the prefix `Twin` are the same, but no type of `main` has their names.
pub struct TwinCount {
	n int
}

pub struct TwinPlain {
	n int
}

pub struct TwinEmbedding {
	Base
}

pub type TwinAny = TwinPlain | int

pub struct TwinHolder {
	count TwinCount
	plain TwinPlain
	any   TwinAny
	more  TwinAny
}

pub fn count() Count {
	return Count{7}
}

pub fn twin_count() TwinCount {
	return TwinCount{7}
}

pub fn embedding() Embedding {
	return Embedding{Base{8}}
}

pub fn twin_embedding() TwinEmbedding {
	return TwinEmbedding{Base{8}}
}

pub fn holder() Holder {
	return Holder{
		count: count()
		plain: plain()
		any:   plain()
		more:  1
	}
}

pub fn twin_holder() TwinHolder {
	return TwinHolder{
		count: twin_count()
		plain: TwinPlain{6}
		any:   TwinPlain{6}
		more:  1
	}
}
