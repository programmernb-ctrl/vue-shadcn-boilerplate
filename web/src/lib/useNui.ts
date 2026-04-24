import { onMounted, onUnmounted } from "vue";

interface NuiMessage<T = unknown> {
    action: string;
    data: T
}

export const useNui = <T = unknown>(action: string, handler: (data: T) => void) => {
    const eventListener = (event: MessageEvent<NuiMessage<T>>) => {
        if (typeof event.data.action !== 'string') throw new Error(`NUI Event Listener failed! action expected type "string" but is "${typeof action}"`);

        const { action: eventAction, data } = event.data;


        if (eventAction === action) {
            handler(data);
        } else {
            throw new Error(`NUI Event Listener failed! mismatch in "action" parameter, returning now...`);
        }
    };

    onMounted(() => window.addEventListener('message', eventListener));
    onUnmounted(() => window.removeEventListener('message', eventListener));
}
