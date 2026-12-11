import { index, pgTable, text, timestamp, uniqueIndex, uuid } from "drizzle-orm/pg-core";
import { metadataColumns } from "./metadata.js";
import { users } from "./users.js";

export const authIdentities = pgTable(
  "auth_identities",
  {
    id: uuid("id").defaultRandom().primaryKey(),
    userId: uuid("user_id")
      .notNull()
      .references(() => users.id, { onDelete: "cascade" }),
    provider: text("provider").notNull(),
    subject: text("subject").notNull(),
    lastSignInMethod: text("last_sign_in_method"),
    lastSeenAt: timestamp("last_seen_at", { withTimezone: true, mode: "date" }),
    ...metadataColumns,
  },
  (table) => [
    uniqueIndex("auth_identities_provider_subject_idx").on(table.provider, table.subject),
    index("auth_identities_user_id_idx").on(table.userId),
  ],
);
