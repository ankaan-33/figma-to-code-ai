import { Card } from "compositions";
import { Flex, Section } from "layout";
import { SliderField, Text, TextHeading, TextSubheading } from "primitives";

const ingredients = [
  { name: "Flour", amount: "240g" },
  { name: "Butter", amount: "50g" },
  { name: "Baking powder", amount: "2 tsp" },
  { name: "Salt", amount: "½ tsp" },
  { name: "Granulated sugar", amount: "300g" },
  { name: "Eggs", amount: "4 large" },
];

export function Demo() {
  return (
    <Section padding="800">
      <Flex container direction="column" gap="800">
        <TextHeading>Ingredients</TextHeading>
        <SliderField
          label="Serves"
          minValue={1}
          maxValue={10}
          defaultValue={4}
          showOutput
        />
        <Flex direction="column" gap="400">
          {ingredients.map(({ name, amount }) => (
            <Card key={name} direction="horizontal">
              <Flex direction="column">
                <TextSubheading>{name}</TextSubheading>
                <Text style={{ color: "var(--sds-color-text-default-secondary)" }}>
                  {amount}
                </Text>
              </Flex>
            </Card>
          ))}
        </Flex>
      </Flex>
    </Section>
  );
}
