# Perl http get request project

use LWP::Simple;

print("Perl http get request project : \n");

print("Enter the url (ex : https://example.com) : ");
my $entred_url = <STDIN>;
chomp $entred_url;

print("Would you like to save the page in a html file? (y,n) ");
my $save_question = <STDIN>;
chomp $save_question;

if (lc($save_question) eq "y") {
    print("Enter the filename and directory to save (ex : ./page.html) : ");
    my $entred_filename = <STDIN>;
    chomp $entred_filename;

    $content = getstore($entred_url , $entred_filename);

    die "Can't GET $entred_url" if (! defined $content);

    print("Page saved successfully ! \n");

} elsif (lc($save_question) eq "n") {
    $content = get($entred_url);

    die "Can't GET $entred_url" if (! defined $content);

    print("$content \n");
}