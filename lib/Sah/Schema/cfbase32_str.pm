package Sah::Schema::cfbase32_str;

use strict;

# AUTHORITY
# DATE
# DIST
# VERSION

our $schema = [str => {
    summary => "A Crockford's Base 32-encoded string",
    match => qr/\A[0-9A-HJKMNP-TV-Z]*\Z/,
    'prefilters' => [
        'Str::upcase',
        'CrockfordBase32::normalize',
    ],
    examples => [
        {value=>'', valid=>1},
        {value=>'123', valid=>1},
        {value=>'L23OIabc', valid=>1, validated_value=>'12301ABC'},
        {value=>'1U', valid=>0, 'invalid digit'},
        {value=>'1_', valid=>0, 'invalid digit'},
    ],
}];

1;

# ABSTRACT:
