import Link from "next/link"
import ModeIcon from "../icons/ModeIcon"
import { blueButtonClassName, buttonClassName, outlineBlueButtonClassName } from "../forms/Buttons"

export const LoggedOutPrompt = () => {
    return (
        <div className="rounded-xl border border-dashed border-slate-300 bg-slate-50/70 p-8 text-center">
            <div className="mx-auto mb-4 flex justify-center gap-3">
                <ModeIcon type="train" />
                <ModeIcon type="bus" />
            </div>
            <h2 className="text-lg font-semibold text-slate-900">
                Log your journeys
            </h2>
            <p className="mx-auto mt-1 max-w-sm text-sm text-slate-500">
                Sign in or create an account to record your trips
            </p>
            <div className="mt-6 flex flex-col justify-center gap-3 sm:flex-row">
                <Link
                    href="/login"
                    className={`${buttonClassName} ${blueButtonClassName}`}
                >
                    Log in
                </Link>
                <Link
                    href="/register"
                    className={`${buttonClassName} ${outlineBlueButtonClassName}`}
                >
                    Create account
                </Link>
            </div>
        </div >
    )
}
