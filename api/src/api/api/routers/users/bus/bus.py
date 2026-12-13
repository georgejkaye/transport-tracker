from fastapi import APIRouter

from api.api.routers.users.bus import legs, operators, stops, vehicles

router = APIRouter(prefix="/bus")


router.include_router(legs.router)
router.include_router(operators.router)
router.include_router(stops.router)
router.include_router(vehicles.router)
