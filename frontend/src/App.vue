<script setup>
import { onMounted, ref } from 'vue';

const apiMessage = ref('Loading backend status...');
const apiTimestamp = ref('');
const apiError = ref('');

async function loadGreeting() {
  apiError.value = '';

  try {
    const response = await fetch('/api/hello');

    if (!response.ok) {
      throw new Error(`Request failed: ${response.status}`);
    }

    const data = await response.json();
    apiMessage.value = data.message;
    apiTimestamp.value = data.timestamp;
  } catch (error) {
    apiMessage.value = 'Backend is not reachable yet.';
    apiTimestamp.value = '';
    apiError.value = error instanceof Error ? error.message : 'Unknown error';
  }
}

onMounted(loadGreeting);
</script>

<template>
  <main class="app-shell">
    <section class="status-panel">
      <div>
        <p class="eyebrow">Spring Boot 3.0 + Vue 3</p>
        <h1>Project is ready.</h1>
      </div>

      <div class="api-card">
        <span class="label">Backend response</span>
        <strong>{{ apiMessage }}</strong>
        <time v-if="apiTimestamp">{{ apiTimestamp }}</time>
        <small v-if="apiError">{{ apiError }}</small>
      </div>

      <button type="button" @click="loadGreeting">Refresh API</button>
    </section>
  </main>
</template>
