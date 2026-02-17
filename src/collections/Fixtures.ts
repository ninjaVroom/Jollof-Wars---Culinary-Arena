import type { CollectionConfig } from 'payload'

export const Fixtures: CollectionConfig = {
  slug: 'fixtures',
  admin: {
    useAsTitle: 'opponent',
  },
  access: {
    read: () => true,
  },
  fields: [
    {
      name: 'opponent',
      type: 'text',
      required: true,
    },
    {
      name: 'isHome',
      type: 'checkbox',
      label: 'Home Game?',
    },
    {
      name: 'date',
      type: 'date',
      required: true,
    },
    {
      name: 'venue',
      type: 'text',
    },
    {
      name: 'status',
      type: 'select',
      options: ['upcoming', 'live', 'finished'],
      defaultValue: 'upcoming',
    },
    {
      name: 'league', // e.g., "PL", "EFL"
      type: 'text',
    },
    {
      name: 'scoreHome',
      type: 'number',
    },
    {
      name: 'scoreAway',
      type: 'number',
    },
    {
      name: 'timeline',
      type: 'array',
      fields: [
        {
          name: 'time',
          type: 'text', // e.g., "62'"
        },
        {
          name: 'type',
          type: 'select',
          options: ['GOAL', 'SUBSTITUTION', 'BOOKING', 'KICKOFF'],
        },
        {
          name: 'title',
          type: 'text', // e.g., "Mohamed Salah"
        },
        {
          name: 'subtitle',
          type: 'text', // e.g., "Assist: Darwin Núñez"
        },
        {
          name: 'isHighlight', // For goals usually
          type: 'checkbox',
        }
      ],
    },
  ],
}
