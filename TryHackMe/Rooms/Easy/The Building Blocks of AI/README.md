# The Building Blocks of AI

## Room summary

This completed introductory room explains AI and machine learning, the categories of learning algorithms, neural networks and deep learning, and how large language models fit into the broader picture. It is the entry point for the TryHackMe AI Security path and includes guided interactions with the room's AI agents.

## Walkthrough

### 1. Establish the vocabulary

Distinguish AI as the broad field from machine learning, where a system learns patterns from data. Deep learning uses multi-layer neural networks. An LLM is a model trained to process and generate language; it predicts likely token sequences rather than reasoning exactly like a person.

### 2. Review the room's AI-agent platform

Use the provided agent interface to follow the room's explanation and answer its prompts. Treat the agent as a teaching interface: verify its explanations against the task material and keep notes in your own words.

### 3. Classify machine-learning tasks

For each mission, identify the learning setup and justify it:

- **Supervised:** examples include labels or correct answers.
- **Unsupervised:** the system finds patterns in unlabelled data.
- **Semi-supervised:** a small labelled set guides learning over more unlabelled data.
- **Reinforcement:** actions receive rewards or penalties from an environment.

The important step is explaining why the scenario fits the category, not memorizing a label.

### 4. Trace a neural network's flow

In the guided classification exercise, describe raw input features at the input layer, identify patterns combined in hidden layers, and select an output classification. The exercise illustrates that learned weights connect nodes and influence the model's output.

### 5. Connect the foundations to security

Relate data quality and model behavior to security: contaminated training data can shift behavior, sensitive data can appear in outputs, and model integrations can expose new attack surfaces. These are starting concepts for the subsequent AI-security rooms, not a complete threat model.

## Key notes

Keep definitions for AI, ML, deep learning, neural network, model, training data, token, and LLM. For each example, write the input, what the model learns or processes, and the output. This makes later threat analysis easier.

## Accuracy on an imbalanced dataset

**Practice scenario** · A classifier labels all 100 messages benign. Only four were actually malicious.

1. Draw a two-by-two table with actual classes as rows and predictions as columns. Enter four malicious and 96 benign messages in the predicted-benign column.
2. Read off 96 true negatives, four false negatives and zero positive predictions. Calculate accuracy as 96 divided by 100.
3. Calculate malicious recall as zero divided by four. For precision the denominator is zero because no positive predictions were made.

**How to verify** · Accuracy is 96% and malicious recall is 0%. If software reports precision as zero, note the convention used for the zero denominator.

[Back to Easy rooms](../README.md)
