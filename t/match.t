use Test::More tests => 7;
use re::engine::PCRE2;

"a" =~ /b/ ? fail "invalid match" : pass "didn't match on invalid match";
"a" =~ /a/ ? pass "valid match"   : fail "didn't match on valid match";

# GH #41, later matches of //g start at the right offset
is(join(',', '123-45-6789 123-45-6789' =~ /\d{3}/g), '123,678,123,678',
   '//g in list context');
{
    my $s = 'a1b2c3';
    my @got;
    while ($s =~ /([a-z])\d/g) {
        push @got, "$1:$-[0]:" . pos($s);
    }
    is("@got", 'a:0:2 b:2:4 c:4:6', '//g in scalar context');
}
is(join(',', 'xaxbxc' =~ /(?<=x)[a-c]/g), 'a,b,c', '//g with a lookbehind');
is(join(',', 'aaa' =~ /^a/g), 'a', '//g with an anchor');
{
    (my $s = 'foo bar baz') =~ s/\bba/BA/g;
    is($s, 'foo BAr BAz', 's///g');
}
