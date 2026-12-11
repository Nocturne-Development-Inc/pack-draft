import { boolean, pgEnum, pgTable, text, uuid } from "drizzle-orm/pg-core";
import { metadataColumns } from "./metadata.js";

export const userStatusEnum = pgEnum("user_status", ["active"]);
export const userRoleEnum = pgEnum("user_role", ["standard", "admin"]);

export const users = pgTable("users", {
  id: uuid("id").defaultRandom().primaryKey(),
  status: userStatusEnum("status").default("active").notNull(),
  role: userRoleEnum("role").default("standard").notNull(),
  email: text("email"),
  emailVerified: boolean("email_verified").default(false).notNull(),
  ...metadataColumns,
});
