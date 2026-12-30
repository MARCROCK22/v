module m

pub const size = $if linux { 4 } $else { 5 }
