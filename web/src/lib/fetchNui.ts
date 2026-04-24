export const fetchNui = async <T = unknown>(action: string, data: unknown): Promise<T> => {
    const resourceName = (window as any).GetParentResourceName?.() ?? 'nui-frame-app'

    const response = await fetch(`https://${resourceName}/${action}`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify(data)
    })

    if (!response.ok) {
        throw new Error(`fetchNui failed, response not ok!\n\rStatus: ${response.status}`);
    }

    const responseData: T = await response.json();

    return responseData;
}