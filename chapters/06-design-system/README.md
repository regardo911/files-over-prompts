# Chapter 6: the design system

One file. Everything downstream pins it. Thirty minutes, then stop.

## Run this once

Open Claude Code in your vault and paste `design-system-prompt.md`. That is the whole
step.

The prompt asks for five sections: color tokens, a typography scale, a spacing scale,
component basics, and the two layouts every later artifact uses, which are a
single-column long-form for reports and a two-column with sidebar for editors.

## What you get

A single self-contained `.html` file, somewhere between 400 and 800 lines, with no
external CSS or JS. That last part matters more than it looks: it is why you can email
the file, attach it to a PR or drop it on S3 without anything breaking.

Open it in a browser. Click a swatch and the hex should copy. If the colors are wrong,
edit the file. It is yours now.

Save the prompt to `~/wiki/source/design-system-prompt.md` so you can re-run it the
first time your taste moves. `install.sh` puts it there.

## Then stop

The most common way to lose a Saturday is to decide the design system should be
prettier before anything is built on it. By Sunday morning you have a beautiful file
and none of the seven deliverables.

Ugly but functional unblocks the next four chapters. You will know exactly which color
and which spacing value need to change after you have seen the system rendered in five
different artifact shapes, and not before.

Every prompt from here on opens with this line, exactly:

```
Pin: ~/wiki/design-system.html as the visual reference.
```

Skip it and the artifacts come out looking like four separate generations instead of
one set.
