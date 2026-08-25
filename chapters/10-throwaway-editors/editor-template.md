<!-- Chapter 10, the meta-pattern. Verbatim from the book. Two angle-bracket slots to fill; everything else stays. -->

# Throwaway editor template

I need a custom HTML editor for: <DESCRIBE THE TASK IN ONE SENTENCE>

The editor must:
1. Be a single self-contained .html file, no build step.
2. Be purpose-built for THIS task. Not parameterized for reuse.
3. Include the one diagnostic that prevents the failure mode I am
   most likely to hit: <NAME THE DIAGNOSTIC>.
4. End with an export button that emits the resulting state as
   <markdown | JSON | the original config format>.

Pin: ~/wiki/design-system.html as the visual reference.

Save to ~/wiki/editors/<name>.html.
