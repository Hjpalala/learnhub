/**
 * Book Pages Data
 *
 * A multilingual children's book featuring wordplay across Spanish, English, and K'iche' Maya.
 * Each page shows an animal or object eating a food with a similar or same name.
 */

import { BookPage } from '../types/book';

export const BOOK_PAGES: BookPage[] = [
  // PAGE 1 – Donkey + burrito
  {
    imagePath: "images/page1_donkey_burrito.png",
    textSpanish: "El burrito está comiendo un burrito.",
    textEnglish: "The little donkey is eating a burrito.",
    textKiche: "Ri k'ayib' asin k'o taj nrajo' jun burrito.",
  },

  // PAGE 2 – Dog + chuchito
  {
    imagePath: "images/page2_dog_chuchito.png",
    textSpanish: "El chuchito está comiendo un chuchito.",
    textEnglish: "The little dog is eating a chuchito.",
    textKiche: "Ri k'ayib' tz'i' k'o taj nrajo' jun chuchito.",
  },

  // PAGE 3 – Pig + pork
  {
    imagePath: "images/page3_pig_pork.png",
    textSpanish: "El puerquito está comiendo un puerquito.",
    textEnglish: "The little pig is eating pork.",
    textKiche: "Ri k'ayib' k'o'k' k'o taj nrajo' jun k'o'k' ch'ich'.",
  },

  // PAGE 4 – Macaw + guacamaya/fruit
  {
    imagePath: "images/page4_macaw_fruit.png",
    textSpanish: "El guacamayo está comiendo una guacamaya.",
    textEnglish: "The macaw is eating a guacamaya.",
    textKiche: "Ri mo' k'o taj nrajo' jun k'oxom.",
  },

  // PAGE 5 – Corn eating corn
  {
    imagePath: "images/page5_corn_corn.png",
    textSpanish: "El elote está comiendo elote.",
    textEnglish: "The corn cob is eating corn.",
    textKiche: "Ri ixim k'o taj nrajo' ixim.",
  },

  // PAGE 6 – Cacao drinking cacao
  {
    imagePath: "images/page6_cacao_cacao.png",
    textSpanish: "El cacao está tomando cacao.",
    textEnglish: "The cacao is drinking cacao.",
    textKiche: "Ri kakaw k'o taj n-ik' ri kakaw.",
  },

  // PAGE 7 – Hummingbird drinking nectar
  {
    imagePath: "images/page7_hummingbird_nectar.png",
    textSpanish: "El colibrí está bebiendo néctar.",
    textEnglish: "The hummingbird is drinking nectar.",
    textKiche: "Ri tz'unun k'o taj n-ik' ri q'atel.",
  },

  // PAGE 8 – Monkey eating banana
  {
    imagePath: "images/page8_monkey_banana.png",
    textSpanish: "El mono está comiendo banano.",
    textEnglish: "The monkey is eating a banana.",
    textKiche: "Ri b'otz' k'o taj nrajo' jun banano.",
  },

  // PAGE 9 – Chile eating chile
  {
    imagePath: "images/page9_chile_chile.png",
    textSpanish: "El chile está comiendo chile.",
    textEnglish: "The chili pepper is eating chili.",
    textKiche: "Ri aj chile k'o taj nrajo' aj chile.",
  },
];
