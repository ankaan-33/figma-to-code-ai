# Design spec: ingredients panel

Build this in Figma with components from the **Simple Design System** library, so Code Connect can link them to code.

| Element | Component or style | Value |
|---|---|---|
| Title | Heading text style | Ingredients |
| Servings | Slider Field | Label "Serves", showing 4 |
| Each ingredient | Card, horizontal | Name in Subheading, amount in Body Base, secondary text colour |
| Gap between ingredients | `Space/400` | 16px |
| Gap between slider and list | `Space/800` | 32px |

Ingredients: Flour 240g, Butter 50g, Baking powder 2 tsp, Salt ½ tsp, Granulated sugar 300g, Eggs 4 large.

## The annotation

Add this note to the Slider Field in Dev Mode:

```
Slider values:
min: 1
max: 10
default: 4
```

The design only shows the number 4. The limits exist nowhere else, including the prompt, so finding them in the generated code proves the AI read the note.
