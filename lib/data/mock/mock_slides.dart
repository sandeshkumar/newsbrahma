import '../models/slide_model.dart';
import 'mock_images.dart';

class MockSlides {
  MockSlides._();

  static List<SlideModel> forStory(String storyId) {
    return _allSlides[storyId] ?? _defaultSlides(storyId);
  }

  static final _allSlides = <String, List<SlideModel>>{
    'story-1': [
      SlideModel(
        id: 's1-slide-1',
        storyId: 'story-1',
        position: 1,
        content:
            'The concept of vertical cities isn\'t new — architect Paolo Soleri proposed "arcologies" in the 1960s — but only now is technology catching up with imagination. In Singapore, the Tanjong Pagar Centre already houses offices, apartments, a hotel, and a sky garden in a single 290-meter tower.',
        imageUrl: MockImages.architecture[0],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's1-slide-2',
        storyId: 'story-1',
        position: 2,
        content:
            'Saudi Arabia\'s NEOM project takes the idea further with The Line: a 170-kilometer mirrored structure designed to house 9 million people with zero cars, zero streets, and 100% renewable energy. Critics call it a pipe dream; engineers call it the future.',
        imageUrl: MockImages.architecture[1],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's1-slide-3',
        storyId: 'story-1',
        position: 3,
        content:
            'The engineering challenges are immense. Wind loads at 500 meters require tuned mass dampers weighing over 700 tons. Water pressure, waste management, and fire evacuation all demand entirely new solutions. Yet architects like Bjarke Ingels argue these are solvable problems.',
        imageUrl: MockImages.architecture[2],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's1-slide-4',
        storyId: 'story-1',
        position: 4,
        content:
            'Perhaps the most compelling argument for vertical cities is environmental: concentrating 10,000 people per acre dramatically reduces transportation emissions, land use, and infrastructure sprawl. As urbanization accelerates, going up may be the only way forward.',
        imageUrl: MockImages.architecture[3],
        createdAt: DateTime.now(),
      ),
    ],
    'story-2': [
      SlideModel(
        id: 's2-slide-1',
        storyId: 'story-2',
        position: 1,
        content:
            'North Island in the Seychelles — once Richard Branson\'s personal retreat — charges \$6,500 per night for its eleven villas. Each sits on its own private beach, attended by a dedicated butler, chef, and spa therapist. Guests have included the Duke and Duchess of Cambridge on their honeymoon.',
        imageUrl: MockImages.travel[4],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's2-slide-2',
        storyId: 'story-2',
        position: 2,
        content:
            'In the Maldives, Soneva Fushi pioneered the "no news, no shoes" philosophy. Their latest overwater villa comes with a retractable roof for stargazing, an infinity pool that appears to merge with the Indian Ocean, and a private waterslide into the lagoon.',
        imageUrl: MockImages.hotels[4],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's2-slide-3',
        storyId: 'story-2',
        position: 3,
        content:
            'Fiji\'s Laucala Island, owned by Red Bull co-founder Dietrich Mateschitz, may be the most exclusive of all. With just 25 villas on 3,200 acres, it features an 18-hole golf course, a working coconut plantation, and a submarine for exploring the surrounding reef.',
        imageUrl: MockImages.travel[0],
        createdAt: DateTime.now(),
      ),
    ],
    'story-3': [
      SlideModel(
        id: 's3-slide-1',
        storyId: 'story-3',
        position: 1,
        content:
            'At Eleven Madison Park in Manhattan, chef Daniel Humm has replaced his signature lavender-honey duck with a lab-grown version that took three years to perfect. "I challenged my team to taste the difference," he says. "After 200 blind tests, nobody could."',
        imageUrl: MockImages.food[0],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's3-slide-2',
        storyId: 'story-3',
        position: 2,
        content:
            'The technology behind cultivated meat has advanced dramatically. Cells are extracted from a living animal — painlessly via biopsy — and grown in bioreactors that mimic the body\'s conditions. The result is real animal protein without slaughter, requiring 95% less land and 78% less water.',
        imageUrl: MockImages.food[2],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's3-slide-3',
        storyId: 'story-3',
        position: 3,
        content:
            'In Tokyo, three-Michelin-star Sukiyabashi Jiro has begun serving cultivated bluefin tuna. Given that wild bluefin populations have declined 97% since 1970, chef Yoshikazu Ono sees this not as compromise but as the only path to preserving his craft for the next generation.',
        imageUrl: MockImages.food[4],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's3-slide-4',
        storyId: 'story-3',
        position: 4,
        content:
            'The price premium remains significant: lab-grown wagyu costs roughly 4x conventional. But costs are falling 40% annually. Industry analysts predict price parity by 2028. By then, the question won\'t be "why would you eat lab meat?" but "why wouldn\'t you?"',
        imageUrl: MockImages.food[5],
        createdAt: DateTime.now(),
      ),
    ],
    'story-4': [
      SlideModel(
        id: 's4-slide-1',
        storyId: 'story-4',
        position: 1,
        content:
            'Apple\'s Vision Pro 2 arrives with a stunning 8K micro-OLED display per eye — double the original\'s resolution — packed into a form factor that\'s 40% lighter. At \$1,999, it\'s half the price of its predecessor, finally bringing spatial computing within reach of mainstream consumers.',
        imageUrl: MockImages.tech[0],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's4-slide-2',
        storyId: 'story-4',
        position: 2,
        content:
            'The killer feature? A new "ambient mode" that seamlessly blends digital content with your physical environment. Place a virtual 120-inch cinema screen on your living room wall, resize it with a pinch, and it stays anchored even as you walk to the kitchen for a snack.',
        imageUrl: MockImages.tech[4],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's4-slide-3',
        storyId: 'story-4',
        position: 3,
        content:
            'Early adopters report that the device has replaced their monitors, TVs, and tablets. "I haven\'t turned on my 65-inch TV in three weeks," says tech reviewer Marques Brownlee. "The spatial experience is that much better." Apple reports 2 million pre-orders in 48 hours.',
        imageUrl: MockImages.tech[2],
        createdAt: DateTime.now(),
      ),
    ],
    'story-5': [
      SlideModel(
        id: 's5-slide-1',
        storyId: 'story-5',
        position: 1,
        content:
            'Google\'s Willow quantum processor contains 1,000 physical qubits arranged in a surface code that enables real-time error correction — the holy grail of quantum computing. For the first time, adding more qubits actually reduces errors rather than increasing them.',
        imageUrl: MockImages.science[0],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's5-slide-2',
        storyId: 'story-5',
        position: 2,
        content:
            'In a benchmark test, Willow solved a random circuit sampling problem in 4 minutes and 23 seconds. The same calculation would take the world\'s fastest classical supercomputer approximately 47 million years. The gap between quantum and classical computing has never been wider.',
        imageUrl: MockImages.science[3],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's5-slide-3',
        storyId: 'story-5',
        position: 3,
        content:
            'The implications ripple far beyond computing. Pharmaceutical companies are already in talks with Google to use Willow for molecular simulation — potentially reducing drug development timelines from 12 years to 12 months. The quantum advantage is no longer theoretical; it\'s here.',
        imageUrl: MockImages.tech[5],
        createdAt: DateTime.now(),
      ),
    ],
    'story-8': [
      SlideModel(
        id: 's8-slide-1',
        storyId: 'story-8',
        position: 1,
        content:
            'Sabyasachi Mukherjee\'s latest collection "Aakashi" (meaning celestial) draws deeply from Bengal\'s rich textile heritage. Hand-woven Baluchari silk, Jamdani muslin, and Kantha embroidery take center stage in what critics are calling his most personal work.',
        imageUrl: MockImages.fashion[0],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's8-slide-2',
        storyId: 'story-8',
        position: 2,
        content:
            'What makes this collection revolutionary is how it pairs century-old weaving techniques with contemporary silhouettes. A Baluchari lehenga meets a structured corset top. Jamdani drapes into a modern power suit. The juxtaposition is startling and beautiful.',
        imageUrl: MockImages.fashion[1],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's8-slide-3',
        storyId: 'story-8',
        position: 3,
        content:
            'The color palette is vintage Bengal — indigo blues, turmeric yellows, terracotta reds, and pristine whites. Each piece tells a story of the weavers of Shantipur and Nadia who spent months creating these textiles by hand.',
        imageUrl: MockImages.fashion[2],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: 's8-slide-4',
        storyId: 'story-8',
        position: 4,
        content:
            'Prices range from ₹1.5 lakh to ₹25 lakh. Available at Sabyasachi flagship stores in Mumbai, Delhi, Kolkata, and Hyderabad. The bridal pieces are already waitlisted for the next wedding season.',
        imageUrl: MockImages.fashion[3],
        createdAt: DateTime.now(),
      ),
    ],
  };

  static List<SlideModel> _defaultSlides(String storyId) {
    // Use story ID to pick varied images
    final hash = storyId.hashCode.abs();
    final categories = [
      MockImages.hotels,
      MockImages.food,
      MockImages.fashion,
      MockImages.wellness,
      MockImages.travel,
      MockImages.health,
      MockImages.tech,
      MockImages.business,
      MockImages.science,
      MockImages.architecture,
      MockImages.sports,
    ];
    final cat1 = categories[hash % categories.length];
    final cat2 = categories[(hash + 3) % categories.length];
    final cat3 = categories[(hash + 7) % categories.length];

    return [
      SlideModel(
        id: '$storyId-slide-1',
        storyId: storyId,
        position: 1,
        content:
            'In an era of constant change, understanding the forces that shape our world has never been more important. This story takes you behind the headlines to explore the people, ideas, and innovations driving the conversation forward.',
        imageUrl: cat1[hash % cat1.length],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: '$storyId-slide-2',
        storyId: storyId,
        position: 2,
        content:
            'Our team spent weeks researching, interviewing experts, and visiting locations to bring you this comprehensive analysis. What we found challenges conventional wisdom and reveals surprising connections between seemingly unrelated trends.',
        imageUrl: cat2[(hash + 1) % cat2.length],
        createdAt: DateTime.now(),
      ),
      SlideModel(
        id: '$storyId-slide-3',
        storyId: storyId,
        position: 3,
        content:
            'The implications extend far beyond what\'s immediately visible. As industry leaders and policymakers grapple with these changes, the decisions made today will shape outcomes for decades to come. Here\'s what you need to know.',
        imageUrl: cat3[(hash + 2) % cat3.length],
        createdAt: DateTime.now(),
      ),
    ];
  }
}
