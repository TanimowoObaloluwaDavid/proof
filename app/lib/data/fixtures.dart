import '../theme/app_theme.dart';
import 'models.dart';

const starterName = 'Doughlene';
const starterAge = '412 days';
const starterHydration = 100;
const starterHealth = 86;
const starterTemp = 24;

const todayLabel = 'Sunday, 6 December';
const todayShort = 'SUN 06 DEC';

const activeBakeSteps = [
  BakeStep(
    label: 'Feed starter',
    time: '07:00',
    duration: '10 min',
    detail: '1:1:1 with stoneground white. Wait for a domed top.',
    kind: StepKind.feed,
  ),
  BakeStep(
    label: 'Mix dough',
    time: '09:30',
    duration: '20 min',
    detail: '500 g white, 100 g whole wheat, 390 g water. Rest 45 min.',
    kind: StepKind.mix,
  ),
  BakeStep(
    label: 'Bulk ferment',
    time: '10:15',
    duration: '4 hr',
    detail: 'Keep the dough at 24°C. Fold every 30 minutes for two hours.',
    kind: StepKind.rest,
  ),
  BakeStep(
    label: 'Stretch & fold',
    time: '11:15',
    duration: '5 min',
    detail: 'Wet your hand. Lift, stretch, fold. Four folds, rotate the bowl.',
    kind: StepKind.fold,
  ),
  BakeStep(
    label: 'Shape',
    time: '14:30',
    duration: '20 min',
    detail: 'Pre-shape, rest 20 min, then shape tight and stitch the seam.',
    kind: StepKind.shape,
  ),
  BakeStep(
    label: 'Cold proof',
    time: '15:00',
    duration: '12 hr',
    detail: 'Banneton, seam up. Overnight in the fridge at 4°C.',
    kind: StepKind.proof,
  ),
  BakeStep(
    label: 'Bake',
    time: '08:00',
    duration: '45 min',
    detail: 'Dutch oven at 250°C. 20 min lid on, 25 min lid off.',
    kind: StepKind.bake,
  ),
  BakeStep(
    label: 'Cool',
    time: '08:45',
    duration: '90 min',
    detail: 'Wait. The crumb is still setting.',
    kind: StepKind.cool,
  ),
];

const recapSteps = [
  ('07:00', 'Feed', 'Domed in 4h'),
  ('09:30', 'Mix', '78% hydration'),
  ('10:15', 'Bulk', '4h at 24°C'),
  ('14:30', 'Shape', 'Tight & stitched'),
  ('15:00', 'Cold proof', '14h at 4°C'),
  ('08:00', 'Bake', '45 min'),
];

const activeBake = Bake(
  id: 'active',
  title: 'Saturday country',
  subtitle: '78% hydration · 20% whole wheat',
  date: 'Today',
  hydration: 78,
  wholeGrain: 20,
  salt: 2.2,
  starter: 20,
  score: 0,
  crumb: 0,
  crust: 0,
  flavor: 0,
  notes: 'The dough felt alive this morning. A little faster than last week.',
  status: BakeStatus.active,
  seed: 4,
  duration: '24 hr',
  wouldRepeat: true,
  steps: activeBakeSteps,
);

const bakeJournal = [
  Bake(
    id: 'sunday-country',
    title: 'Sunday country',
    subtitle: '78% hydration · 20% whole wheat',
    date: '24 Nov 2026',
    hydration: 78,
    wholeGrain: 20,
    salt: 2.2,
    starter: 20,
    score: 92,
    crumb: 4.6,
    crust: 4.2,
    flavor: 4.8,
    notes:
        'Open crumb, blistered crust, a long finish. The extra fold at 11:00 made the difference. Keep the cold proof at 14 hours.',
    status: BakeStatus.complete,
    seed: 1,
    duration: '23 hr',
    wouldRepeat: true,
  ),
  Bake(
    id: 'weeknight-rye',
    title: 'Weeknight rye',
    subtitle: '72% hydration · 30% dark rye',
    date: '1 Nov 2026',
    hydration: 72,
    wholeGrain: 30,
    salt: 2.4,
    starter: 18,
    score: 84,
    crumb: 3.9,
    crust: 4.4,
    flavor: 4.5,
    notes: 'Dense in the best way. A little more water next time and a shorter bulk.',
    status: BakeStatus.complete,
    seed: 2,
    duration: '18 hr',
    wouldRepeat: true,
  ),
  Bake(
    id: 'olive-rosemary',
    title: 'Olive & rosemary',
    subtitle: '80% hydration · 15% whole wheat',
    date: '18 Oct 2026',
    hydration: 80,
    wholeGrain: 15,
    salt: 2.1,
    starter: 20,
    score: 88,
    crumb: 4.3,
    crust: 4.0,
    flavor: 4.7,
    notes: 'Olives stayed evenly distributed. Rosemary was stronger on day two.',
    status: BakeStatus.complete,
    seed: 3,
    duration: '24 hr',
    wouldRepeat: true,
  ),
  Bake(
    id: 'seeded-batard',
    title: 'Seeded batard',
    subtitle: '76% hydration · 25% whole wheat',
    date: '2 Oct 2026',
    hydration: 76,
    wholeGrain: 25,
    salt: 2.2,
    starter: 22,
    score: 90,
    crumb: 4.4,
    crust: 4.6,
    flavor: 4.3,
    notes: 'The seed soak was worth it. Next time toast the sesame first.',
    status: BakeStatus.complete,
    seed: 5,
    duration: '26 hr',
    wouldRepeat: true,
  ),
  Bake(
    id: 'first-bake',
    title: 'The first bake',
    subtitle: '68% hydration · 10% whole wheat',
    date: '12 Sep 2026',
    hydration: 68,
    wholeGrain: 10,
    salt: 2.0,
    starter: 15,
    score: 61,
    crumb: 2.8,
    crust: 3.2,
    flavor: 3.5,
    notes: 'A little flat, a little pale, completely ours. The beginning.',
    status: BakeStatus.complete,
    seed: 0,
    duration: '20 hr',
    wouldRepeat: false,
  ),
];

const todayTasks = [
  DayTask(
    title: 'Feed starter',
    time: '07:00',
    note: 'Done · 1:1:1',
    done: true,
    active: false,
  ),
  DayTask(
    title: 'Mix dough',
    time: '09:30',
    note: 'Ready when you are',
    done: false,
    active: true,
  ),
  DayTask(
    title: 'Bake',
    time: '18:40',
    note: 'Dutch oven, 250°C',
    done: false,
    active: false,
  ),
];

const starterFeeds = [
  StarterFeed(
    relative: 'Today',
    time: '07:04',
    ratio: '1 : 1 : 1',
    note: 'Domed in 3h 40m. Smells like green apple.',
    temp: '24°C',
  ),
  StarterFeed(
    relative: 'Yesterday',
    time: '19:10',
    ratio: '1 : 2 : 2',
    note: 'A little sleepy. Moved it closer to the radiator.',
    temp: '23°C',
  ),
  StarterFeed(
    relative: 'Fri 4 Dec',
    time: '07:20',
    ratio: '1 : 1 : 1',
    note: 'Fast rise. Bubbles all the way to the lid.',
    temp: '25°C',
  ),
  StarterFeed(
    relative: 'Thu 3 Dec',
    time: '19:05',
    ratio: '1 : 2 : 2',
    note: 'Slower feed. Cool kitchen night.',
    temp: '22°C',
  ),
];

const flours = [
  Flour(
    name: 'Stoneground white',
    mill: 'Sharpham Park · Somerset',
    protein: '12.5%',
    remaining: 1.4,
    total: 2.0,
    color: ProofColors.butter,
    note: 'The everyday base. Nutty, forgiving.',
  ),
  Flour(
    name: 'Whole wheat',
    mill: 'Gilchesters · Northumberland',
    protein: '13.2%',
    remaining: 0.6,
    total: 1.0,
    color: ProofColors.crust,
    note: 'For depth and a faster ferment.',
  ),
  Flour(
    name: 'Dark rye',
    mill: 'Bacheldre · Powys',
    protein: '11.0%',
    remaining: 0.3,
    total: 0.5,
    color: ProofColors.proof,
    note: 'A spoonful changes everything.',
  ),
  Flour(
    name: 'Semolina',
    mill: "Dove's Farm · Shropshire",
    protein: '12.0%',
    remaining: 0.7,
    total: 1.0,
    color: ProofColors.sage,
    note: 'For dusting and a golden crust.',
  ),
];

const shoppingList = [
  ShoppingItem(name: 'Stoneground white', amount: '2 kg', done: false),
  ShoppingItem(name: 'Whole wheat', amount: '1 kg', done: false),
  ShoppingItem(name: 'Dark rye', amount: '500 g', done: true),
  ShoppingItem(name: 'Rice flour', amount: '250 g', done: false),
];

const articles = [
  Article(
    id: 'starter-telling',
    title: 'What your starter is telling you',
    category: 'Starter',
    minutes: 6,
    excerpt:
        'The dome, the smell, the speed of the rise. A field guide to the small signals before you bake.',
    body: [
      'A starter is not a recipe. It is a small, living weather system. The same flour and water can behave differently on a cold Tuesday than on a warm Sunday, and that is not a failure. It is information.',
      'Look for the dome first. A ready starter has risen evenly, with a rounded top and a few bubbles breaking at the surface. If it has collapsed, it is hungry; feed it and give it time. If it is still flat, it may be cold or simply slow.',
      'Then smell it. Green apple, yogurt, a little nail polish: all are normal. The smell should be pleasant enough that you would not mind it on your hands. If it is sharply acetone, the starter has run out of food.',
      'Finally, watch the speed. A 1:1:1 feed at 24°C should peak in three to five hours. If it takes all day, move it somewhere warmer before you bake. If it peaks in two, use it sooner or feed it a little more flour.',
    ],
    accent: ProofColors.proof,
    accentSoft: ProofColors.proofSoft,
  ),
  Article(
    id: 'thirty-second-window',
    title: 'The 30-second window',
    category: 'Shaping',
    minutes: 4,
    excerpt:
        'How to feel the moment when a dough stops fighting you and starts holding its shape.',
    body: [
      'Shaping is mostly listening. The dough tells you when it is ready: it tightens under your hands, stops spreading, and holds a soft tension at the surface.',
      'Pre-shape first. Gather the dough into a loose round, cover it, and walk away for twenty minutes. The gluten needs that pause more than it needs another fold.',
      'When you come back, flour the bench lightly. Shape with the bench scraper, not with brute force. The goal is a skin that feels like the top of a rising loaf, not a drum.',
      'The window is short. If the dough tears, stop and rest it. If it springs back hard, it needs another five minutes. If it stays where you put it, you are there.',
    ],
    accent: ProofColors.crust,
    accentSoft: ProofColors.crustSoft,
  ),
  Article(
    id: 'crust-you-can-hear',
    title: 'A crust you can hear',
    category: 'Bake',
    minutes: 5,
    excerpt:
        'Steam, heat, and patience. The three things standing between a pale loaf and a crackling one.',
    body: [
      'A good crust is a small piece of theater. It begins with steam: the first twenty minutes of a bake need moisture so the loaf can expand before the surface sets.',
      'A Dutch oven is the simplest way to get there. Preheat it properly, load the dough with care, and keep the lid on for the first half of the bake. The trapped steam does the work.',
      'When you take the lid off, the crust begins to color. Do not walk away. The difference between golden and bitter is often two minutes.',
      'Then comes the sound. As the loaf cools, the crust contracts and crackles. That is not a sign of failure. It is the sound of a bake settling into itself.',
    ],
    accent: ProofColors.butter,
    accentSoft: ProofColors.butterSoft,
  ),
  Article(
    id: 'slow-dough',
    title: 'When the dough feels slow',
    category: 'Troubleshooting',
    minutes: 7,
    excerpt:
        'A calm checklist for a cold kitchen, a sleepy starter, and a dough that will not rise.',
    body: [
      'Before you change the recipe, check the room. Dough temperature is the quiet variable. A kitchen at 18°C will make a formula that worked at 24°C feel like a different recipe.',
      'Next, check the starter. Did it peak before you mixed? A starter used at its peak is predictable; one used before or after is a guess.',
      'Then check the flour. Fresh whole grain ferments faster; older flour can be slower. If you changed brands, give the dough another hour before you panic.',
      'Finally, give it time. Most bread problems are solved by waiting, not by adding yeast. Warm the dough gently, keep it covered, and set a timer for thirty minutes. Check again.',
    ],
    accent: ProofColors.sage,
    accentSoft: ProofColors.sageSoft,
  ),
  Article(
    id: 'quiet-bake',
    title: 'The quiet bake',
    category: 'Method',
    minutes: 3,
    excerpt:
        'A case for doing less: one loaf, one bowl, and a schedule that leaves room for the rest of your day.',
    body: [
      'There is a version of bread baking that is all spreadsheets and alarms. There is another version that fits around a life.',
      'This journal is for the second version. One loaf at a time. A starter that gets fed when you make coffee. A bulk ferment that happens while you work.',
      'The point is not perfection. The point is noticing: the smell of the starter, the feel of the dough, the sound of the crust. The loaf is a record of the day.',
    ],
    accent: ProofColors.proof,
    accentSoft: ProofColors.proofSoft,
  ),
];
