<script setup lang="ts">
defineProps<{ eyebrow: string, title: string }>()
</script>

<template>
  <div class="wws-section-title">
    <div>
      <div class="wws-eyebrow">{{ eyebrow }}</div>
      <h2 class="wws-title-large">{{ title }}</h2>
    </div>
    <slot name="trailing" />
  </div>
</template>
