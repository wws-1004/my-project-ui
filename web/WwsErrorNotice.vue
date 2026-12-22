<script setup lang="ts">
import WwsCard from './WwsCard.vue'
defineProps<{ message: string, onRetry?: () => void }>()
</script>

<template>
  <WwsCard class="wws-error" role="alert">
    {{ message }}
    <button v-if="onRetry" type="button" @click="onRetry">重新加载</button>
  </WwsCard>
</template>
