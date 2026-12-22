<script setup lang="ts">
import { ref } from 'vue'

const query = defineModel<string>({ required: true })
withDefaults(defineProps<{ placeholder?: string, label?: string }>(), { placeholder: '搜索' })
const input = ref<HTMLInputElement>()
function clear() {
  query.value = ''
  input.value?.focus()
}
</script>

<template>
  <div class="wws-search">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
      <circle cx="10.5" cy="10.5" r="6.5" /><path d="m16 16 4 4" />
    </svg>
    <input ref="input" v-model="query" type="search" :aria-label="label || placeholder" :placeholder="placeholder">
    <button v-if="query" type="button" aria-label="清空搜索" @click="clear">×</button>
  </div>
</template>
