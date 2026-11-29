from fastapi import APIRouter

from api.api.routers.train import operators, service

router = APIRouter(prefix="/train")


router.include_router(operators.router)
router.include_router(service.router)
