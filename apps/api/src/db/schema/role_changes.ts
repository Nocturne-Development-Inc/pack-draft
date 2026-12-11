import { index, pgTable, timestamp, uuid } from "drizzle-orm/pg-core";
import { userRoleEnum, users } from "./users.js";

export const roleChanges = pgTable(
  "role_changes",
  {
    id: uuid("id").defaultRandom().primaryKey(),
    userId: uuid("user_id")
      .notNull()
      .references(() => users.id, { onDelete: "cascade" }),
    oldRole: userRoleEnum("old_role").notNull(),
    newRole: userRoleEnum("new_role").notNull(),
    changedBy: uuid("changed_by").references(() => users.id, { onDelete: "set null" }),
    changedAt: timestamp("changed_at", { withTimezone: true, mode: "date" }).defaultNow().notNull(),
  },
  (table) => [index("role_changes_user_id_idx").on(table.userId)],
);
