from datetime import datetime
from typing import List, Optional

from fastapi import FastAPI, HTTPException, Request
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from sqlalchemy import Column, DateTime, Integer, MetaData, String, Text, create_engine, Float, Boolean
from sqlalchemy.orm import DeclarativeBase, Session
from sqlalchemy.sql import func

DATABASE_URL = "sqlite:///./moneymind.db"

engine = create_engine(DATABASE_URL, future=True, connect_args={"check_same_thread": False})
metadata = MetaData()

class Base(DeclarativeBase):
    metadata = metadata


class User(Base):
    __tablename__ = "users"
    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100), nullable=False)
    email = Column(String(200), nullable=False, unique=True)
    password_hash = Column(String(255), nullable=False)
    balance = Column(Float, nullable=False, default=0)
    level = Column(Integer, nullable=False, default=1)
    age = Column(Integer, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


class Category(Base):
    __tablename__ = "categories"
    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100), nullable=False, unique=True)
    emoji = Column(String(10), nullable=False)
    color = Column(String(7), nullable=False)
    description = Column(String(255), nullable=True)


class Transaction(Base):
    __tablename__ = "transactions"
    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, nullable=False)
    title = Column(String(200), nullable=False)
    amount = Column(Float, nullable=False)
    category_id = Column(Integer, nullable=False)
    category_emoji = Column(String(10), nullable=False)
    date = Column(String(50), nullable=False)
    time = Column(String(50), nullable=False)
    created_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


class Budget(Base):
    __tablename__ = "budgets"
    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, nullable=False)
    category_id = Column(Integer, nullable=False)
    limit = Column(Float, nullable=False)
    period = Column(String(20), default="month")
    created_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


class Achievement(Base):
    __tablename__ = "achievements"
    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, nullable=False)
    title = Column(String(100), nullable=False)
    description = Column(String(255), nullable=False)
    icon = Column(String(10), nullable=False)
    xp_reward = Column(Integer, default=0)
    unlocked_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


class SpendingLimit(Base):
    __tablename__ = "spending_limits"
    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, nullable=False)
    daily_limit = Column(Float, nullable=False)
    weekly_limit = Column(Float, nullable=False)
    monthly_limit = Column(Float, nullable=False)
    created_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


class Log(Base):
    __tablename__ = "logs"
    id = Column(Integer, primary_key=True, index=True)
    path = Column(String(255), nullable=False)
    method = Column(String(10), nullable=False)
    body = Column(Text, nullable=True)
    status_code = Column(Integer, nullable=False)
    created_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


metadata.create_all(engine)

app = FastAPI(title="MoneyMind Python Backend")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


class UserCreate(BaseModel):
    name: str
    email: str
    password: str


class TransactionIn(BaseModel):
    title: str = Field(..., min_length=1)
    amount: float
    category_id: int
    category_emoji: str = Field(default="💸")
    date: Optional[str] = None
    time: Optional[str] = None


class UserOut(BaseModel):
    model_config = {"from_attributes": True}
    id: int
    name: str
    email: str
    balance: float
    level: int


class TransactionOut(BaseModel):
    model_config = {"from_attributes": True}
    id: int
    title: str
    amount: float
    category_id: int
    category_emoji: str
    date: str
    time: str


class CategoryOut(BaseModel):
    model_config = {"from_attributes": True}
    id: int
    name: str
    emoji: str
    color: str
    description: Optional[str]


class BudgetOut(BaseModel):
    model_config = {"from_attributes": True}
    id: int
    category_id: int
    limit: float
    period: str


@app.middleware("http")
async def log_requests(request: Request, call_next):
    body = await request.body()
    response = await call_next(request)
    with Session(engine) as session:
        session.add(
            Log(
                path=request.url.path,
                method=request.method,
                body=body.decode("utf-8") if body else "",
                status_code=response.status_code,
            )
        )
        session.commit()
    return response


@app.get("/api/status")
def status():
    return {"status": "ok", "server_time": datetime.utcnow().isoformat()}


@app.get("/api/user/{user_id}", response_model=UserOut)
def get_user(user_id: int):
    with Session(engine) as session:
        user = session.query(User).filter(User.id == user_id).first()
        if not user:
            raise HTTPException(status_code=404, detail="User not found")
        return user


@app.get("/api/categories", response_model=List[CategoryOut])
def get_categories():
    with Session(engine) as session:
        return session.query(Category).all()


@app.post("/api/categories", response_model=CategoryOut, status_code=201)
def create_category(name: str, emoji: str, color: str, description: Optional[str] = None):
    with Session(engine) as session:
        category = Category(name=name, emoji=emoji, color=color, description=description)
        session.add(category)
        session.commit()
        session.refresh(category)
        return category


@app.get("/api/transactions/{user_id}", response_model=List[TransactionOut])
def get_transactions(user_id: int):
    with Session(engine) as session:
        return session.query(Transaction).filter(Transaction.user_id == user_id).order_by(Transaction.id.desc()).all()


@app.post("/api/transactions", response_model=TransactionOut, status_code=201)
def add_transaction(user_id: int, payload: TransactionIn):
    now = datetime.now()
    date = payload.date or now.strftime("%d %b %Y")
    time = payload.time or now.strftime("%H:%M")
    transaction = Transaction(
        user_id=user_id,
        title=payload.title,
        amount=payload.amount,
        category_id=payload.category_id,
        category_emoji=payload.category_emoji,
        date=date,
        time=time,
    )
    with Session(engine) as session:
        session.add(transaction)
        session.commit()
        session.refresh(transaction)
        return transaction


@app.get("/api/budgets/{user_id}", response_model=List[BudgetOut])
def get_budgets(user_id: int):
    with Session(engine) as session:
        return session.query(Budget).filter(Budget.user_id == user_id).all()


@app.post("/api/budgets", response_model=BudgetOut, status_code=201)
def create_budget(user_id: int, category_id: int, limit: float, period: str = "month"):
    with Session(engine) as session:
        budget = Budget(user_id=user_id, category_id=category_id, limit=limit, period=period)
        session.add(budget)
        session.commit()
        session.refresh(budget)
        return budget


@app.get("/api/analytics/{user_id}")
def analytics(user_id: int):
    with Session(engine) as session:
        transactions = session.query(Transaction).filter(Transaction.user_id == user_id).all()
        total_spent = sum([tx.amount for tx in transactions])
        categories = {}
        for tx in transactions:
            categories[tx.category_id] = categories.get(tx.category_id, 0) + tx.amount
        return {
            "total_spent": total_spent,
            "transaction_count": len(transactions),
            "spending_by_category": categories,
        }


@app.get("/api/logs", response_model=List[dict])
def get_logs(limit: int = 100):
    with Session(engine) as session:
        logs = session.query(Log).order_by(Log.id.desc()).limit(limit).all()
        return [{"id": log.id, "path": log.path, "method": log.method, "status_code": log.status_code} for log in logs]
from datetime import datetime
from typing import List, Optional

from fastapi import FastAPI, HTTPException, Request
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from sqlalchemy import Column, DateTime, Integer, MetaData, String, Text, create_engine
from sqlalchemy.orm import DeclarativeBase, Session, relationship
from sqlalchemy.sql import func

DATABASE_URL = "sqlite:///./moneymind.db"

engine = create_engine(DATABASE_URL, future=True, connect_args={"check_same_thread": False})
metadata = MetaData()

class Base(DeclarativeBase):
    metadata = metadata


class Log(Base):
    __tablename__ = "logs"

    id = Column(Integer, primary_key=True, index=True)
    path = Column(String(255), nullable=False)
    method = Column(String(10), nullable=False)
    body = Column(Text, nullable=True)
    status_code = Column(Integer, nullable=False)
    created_at = Column(DateTime(timezone=True), server_default=func.datetime("now"))


class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100), nullable=False)
    email = Column(String(200), nullable=False, unique=True)
    balance = Column(Integer, nullable=False, default=0)
    level = Column(Integer, nullable=False, default=1)
    age = Column(Integer, nullable=True)


class Transaction(Base):
    __tablename__ = "transactions"

    id = Column(Integer, primary_key=True, index=True)
    title = Column(String(200), nullable=False)
    amount = Column(Integer, nullable=False)
    category = Column(String(100), nullable=False)
    category_emoji = Column(String(10), nullable=False)
    date = Column(String(50), nullable=False)
    time = Column(String(50), nullable=False)


metadata.create_all(engine)

app = FastAPI(title="MoneyMind Python Backend")

# CORS configuration
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


class TransactionIn(BaseModel):
    title: str = Field(..., min_length=1)
    amount: int
    category: str = Field(..., min_length=1)
    category_emoji: str = Field(default="💸")
    date: Optional[str] = None
    time: Optional[str] = None


class UserOut(BaseModel):
    model_config = {"from_attributes": True}
    name: str
    email: str
    balance: int
    level: int
    age: Optional[int] = None


class TransactionOut(BaseModel):
    model_config = {"from_attributes": True}
    id: int
    title: str
    amount: int
    category: str
    category_emoji: str
    date: str
    time: str


class AnalyticsOut(BaseModel):
    model_config = {"from_attributes": True}
    total_balance: int
    transaction_count: int
    top_categories: List[str]


class LogOut(BaseModel):
    model_config = {"from_attributes": True}
    id: int
    path: str
    method: str
    body: Optional[str] = None
    status_code: int
    created_at: Optional[datetime] = None


@app.middleware("http")
async def log_requests(request: Request, call_next):
    body = await request.body()
    response = await call_next(request)
    with Session(engine) as session:
        session.add(
            Log(
                path=request.url.path,
                method=request.method,
                body=body.decode("utf-8") if body else "",
                status_code=response.status_code,
            )
        )
        session.commit()
    return response


@app.get("/api/status")
def status():
    return {"status": "ok", "server_time": datetime.utcnow().isoformat()}


@app.get("/api/user", response_model=UserOut)
def get_user():
    with Session(engine) as session:
        user = session.query(User).first()
        if not user:
            user = User(name="New User", email="user@money-mind.ai", balance=0, level=1)
            session.add(user)
            session.commit()
            session.refresh(user)
        return user


@app.get("/api/transactions", response_model=List[TransactionOut])
def get_transactions():
    with Session(engine) as session:
        return session.query(Transaction).order_by(Transaction.id.desc()).all()


@app.post("/api/transactions", response_model=TransactionOut, status_code=201)
def add_transaction(payload: TransactionIn):
    now = datetime.now()
    date = payload.date or now.strftime("%d %b %Y")
    time = payload.time or now.strftime("%H:%M")
    transaction = Transaction(
        title=payload.title,
        amount=payload.amount,
        category=payload.category,
        category_emoji=payload.category_emoji,
        date=date,
        time=time,
    )
    with Session(engine) as session:
        session.add(transaction)
        session.commit()
        session.refresh(transaction)
        return transaction


@app.get("/api/analytics", response_model=AnalyticsOut)
def analytics():
    with Session(engine) as session:
        total_balance = sum([tx.amount for tx in session.query(Transaction).all()])
        transactions = session.query(Transaction).all()
        categories = {}
        for tx in transactions:
            categories[tx.category] = categories.get(tx.category, 0) + tx.amount
        sorted_categories = sorted(categories.items(), key=lambda x: abs(x[1]), reverse=True)
        top_categories = [f"{name}: {amount}" for name, amount in sorted_categories[:5]]
        return AnalyticsOut(
            total_balance=total_balance,
            transaction_count=len(transactions),
            top_categories=top_categories,
        )


@app.get("/api/logs", response_model=List[LogOut])
def get_logs():
    with Session(engine) as session:
        return session.query(Log).order_by(Log.id.desc()).limit(100).all()
