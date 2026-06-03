// lib/models/space_model.dart
// Data class representing one space in Sol & Sage.
// Add new spaces or update details here — UI rebuilds automatically.

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SpaceFeature {
  final IconData icon;
  final String text;

  const SpaceFeature({required this.icon, required this.text});
}

class SpaceModel {
  final String id;
  final String number;
  final String verb;        // e.g. "Sip"
  final String name;        // e.g. "Bakery & Coffee Bar"
  final String shortDesc;   // shown on tile card
  final String fullDesc;    // shown on detail screen
  final LinearGradient gradient;
  final IconData icon;
  final List<SpaceFeature> features;
  final String? imagePath;  // asset path — null shows gradient placeholder

  const SpaceModel({
    required this.id,
    required this.number,
    required this.verb,
    required this.name,
    required this.shortDesc,
    required this.fullDesc,
    required this.gradient,
    required this.icon,
    required this.features,
    this.imagePath,
  });
}

// ─────────────────────────────────────────────────────────────
//  ALL SIX SPACES — edit content here
// ─────────────────────────────────────────────────────────────
final List<SpaceModel> allSpaces = [

  SpaceModel(
    id: 'coffee',
    number: '01',
    verb: 'Sip',
    name: 'Bakery & Coffee Bar',
    shortDesc: 'Slow down over something warm. Pastries, teas, and a seat that\'s entirely yours.',
    fullDesc:
        'A slow, calm environment where you can work, journal, study, or simply breathe over something warm. '
        'No rush, no pressure — just you and a seat that\'s yours for as long as you need it.',
    gradient: AppGradients.tileCoffee,
    icon: Icons.coffee_outlined,
    features: [
      const SpaceFeature(icon: Icons.coffee_outlined,      text: 'Signature coffees, teas & seasonal drinks'),
      const SpaceFeature(icon: Icons.bakery_dining_outlined, text: 'Fresh pastries and homemade desserts daily'),
      const SpaceFeature(icon: Icons.chair_outlined,       text: 'Booths, tables, window seats — your pick'),
      const SpaceFeature(icon: Icons.light_mode_outlined,  text: 'Warm amber lighting & soft background music'),
      const SpaceFeature(icon: Icons.power_outlined,       text: 'Charging stations & Wi-Fi at every seat'),
      const SpaceFeature(icon: Icons.deck_outlined,        text: 'Indoor and outdoor seating options'),
    ],
  ),

  SpaceModel(
    id: 'crochet',
    number: '02',
    verb: 'Create',
    name: 'Crochet & Creative Studio',
    shortDesc: 'Make something beautiful with your hands. Yarn walls, workshops, and creative joy.',
    fullDesc:
        'A therapeutic creative space that encourages slowing down and making things with your hands. '
        'Whether you\'re a complete beginner or a seasoned maker, this is your corner.',
    gradient: AppGradients.tileCrochet,
    icon: Icons.yard_outlined,  // phosphor handles this — placeholder
    features: [
      const SpaceFeature(icon: Icons.palette_outlined,     text: 'Curated yarn wall with colours & textures'),
      const SpaceFeature(icon: Icons.school_outlined,      text: 'Beginner-friendly workshops & guided sessions'),
      const SpaceFeature(icon: Icons.group_outlined,       text: 'Group crochet socials — meet your people'),
      const SpaceFeature(icon: Icons.shopping_bag_outlined, text: 'Handmade product display & local maker goods'),
      const SpaceFeature(icon: Icons.inventory_2_outlined, text: 'All supplies available on-site'),
      const SpaceFeature(icon: Icons.favorite_outline,     text: 'Therapeutic, joyful & community-centred'),
    ],
  ),

  SpaceModel(
    id: 'library',
    number: '03',
    verb: 'Read',
    name: 'Reading & Library Nook',
    shortDesc: 'Fiction, poetry, quiet corners. The perfect introvert refuge.',
    fullDesc:
        'A quiet sanctuary for the introvert in you. A curated collection of fiction, poetry, and women\'s '
        'literature in a space that feels like it was built for your kind of peace.',
    gradient: AppGradients.tileLibrary,
    icon: Icons.menu_book_outlined,
    features: [
      const SpaceFeature(icon: Icons.menu_book_outlined,   text: 'Curated shelves — fiction, poetry & women\'s lit'),
      const SpaceFeature(icon: Icons.edit_note_outlined,   text: 'Journaling section with stationery available'),
      const SpaceFeature(icon: Icons.nightlight_outlined,  text: 'Designated quiet zone — hushed & calm'),
      const SpaceFeature(icon: Icons.chair_outlined,       text: 'Reading chairs, window seats & floor cushions'),
      const SpaceFeature(icon: Icons.people_outlined,      text: 'Book club meetings & reading circles'),
      const SpaceFeature(icon: Icons.bookmark_outline,     text: 'Rotating displays & book recommendations'),
    ],
  ),

  SpaceModel(
    id: 'beauty',
    number: '04',
    verb: 'Glow',
    name: 'Hair & Makeup Studio',
    shortDesc: 'Reconnect with yourself. Styling, consultations, and a space that celebrates you.',
    fullDesc:
        'A confident, elegant studio where you can prepare for an event, treat yourself, or simply '
        'feel good in your own skin. Beauty as self-care, not performance.',
    gradient: AppGradients.tileBeauty,
    icon: Icons.auto_awesome_outlined,
    features: [
      const SpaceFeature(icon: Icons.auto_awesome_outlined, text: 'Full hair styling & treatment services'),
      const SpaceFeature(icon: Icons.face_retouching_natural_outlined, text: 'Professional makeup artistry & consultations'),
      const SpaceFeature(icon: Icons.light_mode_outlined,   text: 'Vanity mirrors with perfect lighting'),
      const SpaceFeature(icon: Icons.chair_outlined,        text: 'Comfortable salon-style seating'),
      const SpaceFeature(icon: Icons.calendar_today_outlined, text: 'Walk-ins welcome — appointments available too'),
      const SpaceFeature(icon: Icons.favorite_outline,      text: 'Confidence-boosting & feminine atmosphere'),
    ],
  ),

  SpaceModel(
    id: 'nails',
    number: '05',
    verb: 'Express',
    name: 'Nail Studio',
    shortDesc: 'Custom nail art, seasonal collections. Your nails, your canvas.',
    fullDesc:
        'A social self-care area focused on beauty, creativity, and relaxation. '
        'From minimalist to maximalist — your nails are your canvas here.',
    gradient: AppGradients.tileNails,
    icon: Icons.brush_outlined,
    features: [
      const SpaceFeature(icon: Icons.brush_outlined,        text: 'Custom nail art — minimalist to intricate'),
      const SpaceFeature(icon: Icons.palette_outlined,      text: 'Seasonal colour collections updated regularly'),
      const SpaceFeature(icon: Icons.group_outlined,        text: 'Social space — bring a friend, meet someone new'),
      const SpaceFeature(icon: Icons.star_outline,          text: 'Gel, acrylic & natural nail care options'),
      const SpaceFeature(icon: Icons.chair_outlined,        text: 'Comfortable seating with soft aesthetic lighting'),
      const SpaceFeature(icon: Icons.favorite_outline,      text: 'Purely expressive, purely you'),
    ],
  ),

  SpaceModel(
    id: 'garden',
    number: '06',
    verb: 'Connect',
    name: 'Garden Patio & Community Lounge',
    shortDesc: 'Open air, string lights, greenery. Where community naturally blooms.',
    fullDesc:
        'The heart of Sol & Sage. Our garden patio is the shared community lounge — '
        'open air, string lights, and natural greenery creating the atmosphere where '
        'friendships form without even trying.',
    gradient: AppGradients.tileGarden,
    icon: Icons.local_florist_outlined,
    features: [
      const SpaceFeature(icon: Icons.park_outlined,         text: 'Lush natural greenery & outdoor seating'),
      const SpaceFeature(icon: Icons.wb_twilight_outlined,  text: 'String lights for warm evening ambience'),
      const SpaceFeature(icon: Icons.event_outlined,        text: 'Community events, socials & casual gatherings'),
      const SpaceFeature(icon: Icons.campaign_outlined,     text: 'Community noticeboard & local connections'),
      const SpaceFeature(icon: Icons.handshake_outlined,    text: 'Where women meet, talk & belong'),
      const SpaceFeature(icon: Icons.wb_sunny_outlined,     text: 'Perfect from morning coffee to evening socials'),
    ],
  ),

];