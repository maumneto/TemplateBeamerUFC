# Read by latexmk, also on Overleaf.
# After Biber, biblatex adds internal records to the .aux that do not change the slides.
# Ignoring them avoids a third LaTeX run. Real changes still cause a new run.
$hash_calc_ignore_pattern{'aux'} = '^\\\\abx\@aux\@(read\@bbl|defaultrefcontext\{\d+\}\{[^}]*\}\{[^/}]*/global//global/global/global\})';
