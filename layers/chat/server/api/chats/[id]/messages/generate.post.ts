import { getMessagesByChatId, createMessageForChat } from '../../../../repository/chatRepository'
import {  createOllamaModel, generateChatResponse } from '../../../../services/ai-service'

export default defineEventHandler(async (event) => {

    const { id } = getRouterParams(event)

    const history = await getMessagesByChatId(id)

    // const openAi = createOpenAIModel(useRuntimeConfig().openaiApiKey)

    const openAi = createOllamaModel()

    const reply = await generateChatResponse(openAi, history)


    return createMessageForChat({
        chatId: id,
        content: reply,
        role: 'assistant'
    })
})