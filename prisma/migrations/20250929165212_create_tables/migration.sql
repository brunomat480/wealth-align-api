/*
  Warnings:

  - You are about to drop the column `createdAt` on the `Insurance` table. All the data in the column will be lost.
  - You are about to drop the column `insuredAmount` on the `Insurance` table. All the data in the column will be lost.
  - You are about to drop the column `premiumMonthly` on the `Insurance` table. All the data in the column will be lost.
  - You are about to drop the column `simulationId` on the `Insurance` table. All the data in the column will be lost.
  - You are about to drop the column `createdFromSimulationId` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the column `groupId` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the column `isLatest` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the column `isLegacy` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the column `isSituation` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the column `lifeStatus` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the column `rateReal` on the `Simulation` table. All the data in the column will be lost.
  - You are about to drop the `Asset` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `AssetRecord` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Movement` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ProjectionCache` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `SimulationGroup` table. If the table is not empty, all the data it contains will be lost.
  - Added the required column `clientId` to the `Insurance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `insuredValue` to the `Insurance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `monthlyPremium` to the `Insurance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `clientId` to the `Simulation` table without a default value. This is not possible if the table is not empty.
  - Added the required column `name` to the `Simulation` table without a default value. This is not possible if the table is not empty.
  - Added the required column `realRate` to the `Simulation` table without a default value. This is not possible if the table is not empty.
  - Added the required column `situation` to the `Simulation` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE "public"."Asset" DROP CONSTRAINT "Asset_simulationId_fkey";

-- DropForeignKey
ALTER TABLE "public"."AssetRecord" DROP CONSTRAINT "AssetRecord_assetId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Insurance" DROP CONSTRAINT "Insurance_simulationId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Movement" DROP CONSTRAINT "Movement_simulationId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Simulation" DROP CONSTRAINT "Simulation_groupId_fkey";

-- AlterTable
ALTER TABLE "public"."Insurance" DROP COLUMN "createdAt",
DROP COLUMN "insuredAmount",
DROP COLUMN "premiumMonthly",
DROP COLUMN "simulationId",
ADD COLUMN     "clientId" INTEGER NOT NULL,
ADD COLUMN     "insuredValue" DOUBLE PRECISION NOT NULL,
ADD COLUMN     "monthlyPremium" DOUBLE PRECISION NOT NULL;

-- AlterTable
ALTER TABLE "public"."Simulation" DROP COLUMN "createdFromSimulationId",
DROP COLUMN "groupId",
DROP COLUMN "isLatest",
DROP COLUMN "isLegacy",
DROP COLUMN "isSituation",
DROP COLUMN "lifeStatus",
DROP COLUMN "rateReal",
ADD COLUMN     "clientId" INTEGER NOT NULL,
ADD COLUMN     "name" TEXT NOT NULL,
ADD COLUMN     "realRate" DOUBLE PRECISION NOT NULL,
ADD COLUMN     "situation" TEXT NOT NULL;

-- DropTable
DROP TABLE "public"."Asset";

-- DropTable
DROP TABLE "public"."AssetRecord";

-- DropTable
DROP TABLE "public"."Movement";

-- DropTable
DROP TABLE "public"."ProjectionCache";

-- DropTable
DROP TABLE "public"."SimulationGroup";

-- CreateTable
CREATE TABLE "public"."Client" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Client_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Allocation" (
    "id" SERIAL NOT NULL,
    "clientId" INTEGER NOT NULL,
    "type" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "financingStart" TIMESTAMP(3),
    "installments" INTEGER,
    "interestRate" DOUBLE PRECISION,
    "downPayment" DOUBLE PRECISION,

    CONSTRAINT "Allocation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Version" (
    "id" SERIAL NOT NULL,
    "simulationId" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "warning" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "Version_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Transaction" (
    "id" SERIAL NOT NULL,
    "clientId" INTEGER NOT NULL,
    "type" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "frequency" TEXT NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3),

    CONSTRAINT "Transaction_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "public"."Allocation" ADD CONSTRAINT "Allocation_clientId_fkey" FOREIGN KEY ("clientId") REFERENCES "public"."Client"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Simulation" ADD CONSTRAINT "Simulation_clientId_fkey" FOREIGN KEY ("clientId") REFERENCES "public"."Client"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Version" ADD CONSTRAINT "Version_simulationId_fkey" FOREIGN KEY ("simulationId") REFERENCES "public"."Simulation"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Transaction" ADD CONSTRAINT "Transaction_clientId_fkey" FOREIGN KEY ("clientId") REFERENCES "public"."Client"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Insurance" ADD CONSTRAINT "Insurance_clientId_fkey" FOREIGN KEY ("clientId") REFERENCES "public"."Client"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
