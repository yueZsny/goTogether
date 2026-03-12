import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import { PrismaClient } from '@prisma/client';

dotenv.config();

const app = express();
const prisma = new PrismaClient();

app.use(cors());
app.use(express.json());

// 健康检查
app.get('/health', (_req, res) => {
  res.json({ status: 'ok' });
});

// 简单示例：获取活动列表（首页用）
app.get('/api/activities', async (req, res) => {
  try {
    const { city, type, isFree } = req.query;

    const activities = await prisma.activity.findMany({
      where: {
        city: city && city !== 'all' ? String(city) : undefined,
        type: type ? String(type) : undefined,
        isFree: typeof isFree === 'string' ? isFree === 'true' : undefined,
      },
      orderBy: {
        startTime: 'asc',
      },
      include: {
        creator: true,
      },
    });

    res.json(activities);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Failed to fetch activities' });
  }
});

// 创建活动（创建活动页提交后端）
app.post('/api/activities', async (req, res) => {
  try {
    const {
      creatorId,
      title,
      description,
      type,
      coverImageUrl,
      city,
      address,
      isOnline,
      startTime,
      endTime,
      limitParticipants,
      maxParticipants,
      isFree,
      price,
    } = req.body;

    const activity = await prisma.activity.create({
      data: {
        creatorId,
        title,
        description,
        type,
        coverImageUrl,
        city,
        address,
        isOnline,
        startTime: new Date(startTime),
        endTime: endTime ? new Date(endTime) : null,
        limitParticipants,
        maxParticipants: limitParticipants ? maxParticipants : null,
        isFree,
        price: isFree ? null : price,
      },
    });

    res.status(201).json(activity);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Failed to create activity' });
  }
});

// 活动详情（活动详情页用）
app.get('/api/activities/:id', async (req, res) => {
  try {
    const id = Number(req.params.id);
    const activity = await prisma.activity.findUnique({
      where: { id },
      include: {
        creator: true,
        registrations: true,
        comments: {
          include: { user: true },
          orderBy: { createdAt: 'desc' },
        },
      },
    });

    if (!activity) {
      return res.status(404).json({ message: 'Activity not found' });
    }

    res.json(activity);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Failed to fetch activity detail' });
  }
});

// 活动报名
app.post('/api/activities/:id/register', async (req, res) => {
  try {
    const activityId = Number(req.params.id);
    const { userId } = req.body as { userId: number };

    const activity = await prisma.activity.findUnique({ where: { id: activityId } });
    if (!activity) {
      return res.status(404).json({ message: 'Activity not found' });
    }

    if (activity.limitParticipants && activity.maxParticipants !== null) {
      const count = await prisma.activityRegistration.count({
        where: { activityId, status: 0 },
      });
      if (count >= activity.maxParticipants) {
        return res.status(400).json({ message: 'Activity is full' });
      }
    }

    const registration = await prisma.activityRegistration.upsert({
      where: {
        activityId_userId: {
          activityId,
          userId,
        },
      },
      update: { status: 0 },
      create: {
        activityId,
        userId,
        status: 0,
      },
    });

    res.status(201).json(registration);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Failed to register activity' });
  }
});

// 发表评论
app.post('/api/activities/:id/comments', async (req, res) => {
  try {
    const activityId = Number(req.params.id);
    const { userId, content } = req.body as { userId: number; content: string };

    const comment = await prisma.activityComment.create({
      data: {
        activityId,
        userId,
        content,
      },
      include: {
        user: true,
      },
    });

    res.status(201).json(comment);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Failed to add comment' });
  }
});

// 个人中心：获取用户基本信息和统计
app.get('/api/users/:id/profile', async (req, res) => {
  try {
    const id = Number(req.params.id);

    const user = await prisma.user.findUnique({
      where: { id },
      include: {
        activities: true,
        registrations: true,
        notificationSetting: true,
      },
    });

    if (!user) {
      return res.status(404).json({ message: 'User not found' });
    }

    const publishedCount = await prisma.activity.count({
      where: { creatorId: id },
    });

    const joinedCount = await prisma.activityRegistration.count({
      where: { userId: id, status: 0 },
    });

    res.json({
      user,
      stats: {
        publishedCount,
        joinedCount,
      },
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Failed to fetch user profile' });
  }
});

const port = Number(process.env.PORT) || 4000;

app.listen(port, () => {
  console.log(`Server is running on http://localhost:${port}`);
});

