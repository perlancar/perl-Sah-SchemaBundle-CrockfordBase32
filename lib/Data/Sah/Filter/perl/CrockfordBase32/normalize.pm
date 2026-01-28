package Data::Sah::Filter::perl::CrockfordBase32::normalize;

use 5.010001;
use strict;
use warnings;

# AUTHORITY
# DATE
# DIST
# VERSION

sub meta {
    +{
        v => 1,
        summary => "Normalize Crockford's Base 32 encoding digits",
    };
}

sub filter {
    my %args = @_;

    my $dt = $args{data_term};

    my $res = {};

    $res->{expr_filter} = join(
        "",
        "do { my \$tmp = $dt; ",
        "if (ref \$tmp) { \$tmp } ",
        "else { ", (
            "\$tmp =~ tr/iIlLoO/111100/; ",
            "\$tmp; "),
        "} }",
    );

    $res;
}

1;
# ABSTRACT:

=for Pod::Coverage ^(meta|filter)$

=head1 DESCRIPTION

This prefilter rule can normalize strings in the form of:

 Foo:Bar
 Foo-Bar
 Foo/Bar.pm
 Foo/Bar
 Foo.Bar

into:

 Foo::Bar

This rule can also handle version after module name, e.g.:

 Foo::Bar@1.23

as well as optional import arguments like perl's C<-M>:

 Foo::Bar=arg1,arg2
 Foo::Bar@1.23=arg1,arg2

For convenience with bash completion (because C<=> is by default a word-breaking
character in bash, while C<,> is not) you can use C<,> instead of C<=> and it
will be normalized to C<=>.

 Foo::Bar,arg1,arg2           # will become Foo::Bar=arg1,arg2
 Foo::Bar@1.23,arg1,arg2      # will become Foo::Bar@1.23=arg1,arg2
