# Chapter 9: design artifacts

Motion cannot be described, only felt. This is the chapter where HTML stops being the
better format and starts being the only one.

## Four artifacts

| Prompt | Produces |
|---|---|
| `component-variants-prompt.md` | A contact sheet of one element, size by state, with a copy-as-CSS button per cell |
| `animation-prototype-prompt.md` | A live prototype with sliders and a copy-parameters button |
| `svg-illustration-prompt.md` | An inline-SVG flowchart, failure paths in a contrasting color, hover tooltips |
| `slide-deck-prompt.md` | A six-slide deck you arrow-key through, linking the other three |

Two of the four are saved to `~/wiki/source/` by the book and by `install.sh`. The
animation and slide-deck prompts never get a save path in the chapter, so they live
here in the clone.

The animation file carries the original prompt whole and then the slotted version
underneath, because chapter 9 tells you which two things to substitute but does not
print the result.

## The order to build them in

Not all four in one sitting. The chapter puts it at about two and a half hours with a
break, and the break is not padding.

1. Component variants first, roughly twenty minutes. Lowest stakes, because the
   content already exists in your codebase and you are only re-rendering it.
2. The animation prototype, roughly forty-five minutes. Half of that is picking the
   element; the other half is renaming sliders until a non-engineer can find the right
   one without asking.
3. Break. Then the flowchart. This prompt has the highest variance of the four, and a
   tired reader ships a diagram with two edges pointing at the wrong nodes and finds
   out when a colleague asks about it.
4. The deck last, roughly twenty minutes. It cannot go first; it links the other
   three.

## The checkpoint is a person

Send the animation prototype to one non-engineer. A designer, a PM, a marketer. Ask
them to find the easing slider and try the presets. Explain nothing else.

If they do it without asking how, the pattern is working. If they get stuck, the
slider labels are the problem, not them. Re-prompt for plain-language labels and send
it again.

## The pin line

Every one of the four prompts opens with it:

```
Pin: ~/wiki/design-system.html as the visual reference.
```

The single most common failure across all four is generic styling, and it has one
cause, which is skipping that line. Four artifacts that look like four separate
generations do not read as a set, and a designer will react to that before they react
to anything on the page.
