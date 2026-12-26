# Skincare Product Recommendation Chatbot

A chatbot that recommends skincare products. Customers describe what they need in their own words and get matching products with a picture, price, skin type, and shop link.

**Tools:** Voiceflow, Make.com, Google Sheets, GPT-3.5 Turbo

[Try the chatbot](https://creator.voiceflow.com/share/693117a376526087c2e0a21d/development)

## What it can do

- Recommend up to four products for a request, such as "a toner for oily skin".
- Cover cleansers, toners, serums, moisturizers, and sunscreens for normal, oily, dry, combination, and sensitive skin.
- Say when there is no exact match and suggest a close alternative.
- Show a list of best sellers.
- Answer general questions from its knowledge base.

## How it works

```
customer message
  -> AI checks: is this a product request?
       no  -> answer from the knowledge base
       yes -> AI turns the message into a spreadsheet query
              -> Make.com runs the query on Google Sheets
              -> chatbot shows product cards and a short explanation
```

Products are kept in a Google Sheet, so the shop can update them without changing the chatbot.

## Files

`Skincare_assistant.vf` is the Voiceflow project. Import it into Voiceflow to see the full design. To run your own copy, connect your own Google Sheet and Make.com scenario.
