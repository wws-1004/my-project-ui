<script setup lang="ts">
withDefaults(defineProps<{
  type?: 'submit' | 'button' | 'reset'
  disabled?: boolean
  busy?: boolean
}>(), { type: 'button' })
</script>

<template>
  <button class="wws-button" :type="type" :disabled="disabled || busy" :aria-busy="busy">
    <span v-if="busy" class="wws-spinner" aria-hidden="true"></span>
    <slot v-else name="icon" />
    <slot />
  </button>
</template>
