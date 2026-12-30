module conf

pub const debug = $d('my_debug', false)
pub const level = $d('my_level', 3)
pub const label = $d('my_label', 'none')
pub const is_windows = $if windows { true } $else { false }
pub const alias = level
