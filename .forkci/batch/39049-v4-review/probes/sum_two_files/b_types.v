module main

struct Thing {
	name string
}

type Value = Thing | []Value | string
