import type { FastifyPluginAsyncZod } from "fastify-type-provider-zod";
import { z } from "zod";
import { users } from "../db/schema/users.js";

const userSchema = z.object({
  id: z.uuid(),
  name: z.string(),
  email: z.string(),
  createdAt: z.date(),
  updatedAt: z.date(),
  createdBy: z.uuid().nullable(),
  updatedBy: z.uuid().nullable(),
});

export const userRoutes: FastifyPluginAsyncZod = async (app) => {
  app.get(
    "/users",
    {
      schema: {
        response: {
          200: z.array(userSchema),
        },
      },
    },
    async () => app.db.select().from(users),
  );
};
