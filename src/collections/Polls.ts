import type { CollectionConfig } from 'payload'

export const Polls: CollectionConfig = {
  slug: 'polls',
  access: {
    read: () => true,
  },
  fields: [
    {
      name: 'question',
      type: 'text',
      required: true,
    },
    {
      name: 'isActive',
      type: 'checkbox',
      defaultValue: false,
    },
    {
      name: 'options',
      type: 'array',
      fields: [
        {
          name: 'player',
          type: 'relationship',
          relationTo: 'players',
        },
        {
          name: 'votes',
          type: 'number',
          defaultValue: 0,
        },
      ],
    },
  ],
}
