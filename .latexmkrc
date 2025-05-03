add_cus_dep('svg', 'pdf', 0, 'svg_to_pdf');

sub svg_to_pdf {
    my ($base_name, $path, $ext) = fileparse($_[0], qr/\.[^.]*/);
    return system("inkscape --export-area-drawing --export-type=pdf --export-filename='$path$base_name.pdf' '$path$base_name.svg'");
}

$pdf_mode = 5;  # xelatex with shell escape
$xelatex = "xelatex -shell-escape -interaction=nonstopmode %O %S";