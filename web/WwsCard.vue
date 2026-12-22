<script setup lang="ts">
withDefaults(defineProps<{ as?: 'div' | 'article' | 'section' | 'form' | 'aside' }>(), { as: 'div' })
</script>

<template>
  <component :is="as" class="wws-card"><slot /></component>
</template>
