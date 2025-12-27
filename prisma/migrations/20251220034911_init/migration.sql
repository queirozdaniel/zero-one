-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "nuxt_app";

-- CreateEnum
CREATE TYPE "nuxt_app"."MessageRole" AS ENUM ('user', 'assistant');

-- CreateTable
CREATE TABLE "nuxt_app"."User" (
    "id" TEXT NOT NULL,
    "email" TEXT,
    "name" TEXT,
    "provider" TEXT,
    "providerId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nuxt_app"."Project" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Project_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nuxt_app"."Chat" (
    "id" TEXT NOT NULL,
    "title" TEXT,
    "userId" TEXT NOT NULL,
    "projectId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Chat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nuxt_app"."Message" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "role" "nuxt_app"."MessageRole" NOT NULL,
    "chatId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Message_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_providerId_key" ON "nuxt_app"."User"("providerId");

-- CreateIndex
CREATE INDEX "User_providerId_idx" ON "nuxt_app"."User"("providerId");

-- CreateIndex
CREATE INDEX "User_email_idx" ON "nuxt_app"."User"("email");

-- CreateIndex
CREATE INDEX "Project_userId_idx" ON "nuxt_app"."Project"("userId");

-- CreateIndex
CREATE INDEX "Chat_userId_idx" ON "nuxt_app"."Chat"("userId");

-- CreateIndex
CREATE INDEX "Message_chatId_idx" ON "nuxt_app"."Message"("chatId");

-- AddForeignKey
ALTER TABLE "nuxt_app"."Project" ADD CONSTRAINT "Project_userId_fkey" FOREIGN KEY ("userId") REFERENCES "nuxt_app"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nuxt_app"."Chat" ADD CONSTRAINT "Chat_userId_fkey" FOREIGN KEY ("userId") REFERENCES "nuxt_app"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nuxt_app"."Chat" ADD CONSTRAINT "Chat_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "nuxt_app"."Project"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nuxt_app"."Message" ADD CONSTRAINT "Message_chatId_fkey" FOREIGN KEY ("chatId") REFERENCES "nuxt_app"."Chat"("id") ON DELETE CASCADE ON UPDATE CASCADE;
