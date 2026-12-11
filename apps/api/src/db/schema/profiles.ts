import { pgEnum, pgTable, text, uniqueIndex, uuid } from "drizzle-orm/pg-core";
import { metadataColumns } from "./metadata.js";
import { users } from "./users.js";

export const profileVisibilityEnum = pgEnum("profile_visibility", ["public", "private"]);

export const profiles = pgTable(
  "profiles",
  {
    userId: uuid("user_id")
      .primaryKey()
      .references(() => users.id, { onDelete: "cascade" }),
    username: text("username").notNull(),
    usernameNormalized: text("username_normalized").notNull(),
    avatarColor: text("avatar_color").notNull(),
    visibility: profileVisibilityEnum("visibility").default("public").notNull(),
    ...metadataColumns,
  },
  (table) => [uniqueIndex("profiles_username_normalized_idx").on(table.usernameNormalized)],
);
