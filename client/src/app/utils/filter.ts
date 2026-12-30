export const filterByText = (stringsToCheck: any[], query: string) => {
    if (!query.trim()) {
        return true
    }
    const lowerCaseQuery = query.toLowerCase()
    for (const stringToCheck of stringsToCheck) {
        if (
            stringToCheck !== undefined &&
            stringToCheck !== null &&
            String(stringToCheck).toLowerCase().includes(lowerCaseQuery)
        ) {
            return true
        }
    }
    return false
}
