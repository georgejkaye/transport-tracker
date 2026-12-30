interface TrainVehicle {
    class_no: number
    class_name: string | null
    subclass_no: number | null
    subclass_name: string | null
}

interface ClassGrouping {
    classNo: number
    className: string | null
    subclasses: Map<number, string | null>
}

export interface SubclassOption {
    value: string
    label: string
    subclassNo: number
}

export interface ClassGroupOption {
    classNo: number
    value: string
    label: string
    subclasses: SubclassOption[]
}

export const getClassGroups = (
    vehicles: TrainVehicle[],
): ClassGroupOption[] => {
    const groups = new Map<number, ClassGrouping>()

    for (const v of vehicles) {
        let group = groups.get(v.class_no)
        if (!group) {
            group = {
                classNo: v.class_no,
                className: v.class_name ?? null,
                subclasses: new Map(),
            }
            groups.set(v.class_no, group)
        } else if (!group.className && v.class_name) {
            group.className = v.class_name
        }

        if (v.subclass_no != null) {
            const existingName = group.subclasses.get(v.subclass_no)
            if (!existingName) {
                group.subclasses.set(v.subclass_no, v.subclass_name ?? null)
            }
        }
    }

    return Array.from(groups.values())
        .sort((a, b) => a.classNo - b.classNo)
        .map((g) => {
            const baseLabel = g.className
                ? `Class ${g.classNo} (${g.className})`
                : `Class ${g.classNo}`
            const subclasses = Array.from(g.subclasses.entries())
                .sort((a, b) => a[0] - b[0])
                .map(([subclassNo, subclassName]) => ({
                    subclassNo,
                    value: `subclass:${g.classNo}-${subclassNo}`,
                    label: subclassName
                        ? `Class ${g.classNo}/${subclassNo} (${subclassName})`
                        : `Class ${g.classNo}/${subclassNo}`,
                }))

            return {
                classNo: g.classNo,
                value: `class:${g.classNo}`,
                label: baseLabel,
                subclasses,
            }
        })
}
