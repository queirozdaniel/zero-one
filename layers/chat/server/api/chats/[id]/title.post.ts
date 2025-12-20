import { updateChat } from '../../../repository/chatRepository'
import { createOllamaModel, generateChatTitle } from '../../../services/ai-service'
import { UpdateChatTitleSchema } from '../../../schemas'

export default defineEventHandler(async (event) => {
  const { id } = getRouterParams(event)

  const { success, data } = await readValidatedBody(event, UpdateChatTitleSchema.safeParse)

  if (!success) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Bad Request',
    })
  }

  const model = createOllamaModel()
  const title = await generateChatTitle(model, data.message)

  return updateChat(id, {
    title,
  })
})
