Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB66606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Evu2GC5o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QH-0005Cu-Oq; Mon, 14 Dec 2026 10:57:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QA-0005CC-Qy
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:02 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8Q8-0004Ik-6Z
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:01 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso18787135e9.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263817; x=1797868617; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=u1mj51yk7sOV2IvO/K5twhosuICxB/jbFKaG7WIM8qk=;
 b=Evu2GC5oNzw8J/OGf5JaGBw03kzrOkgLygNWuoPlLLliOMQGAXVWriBMsu4NlO9UgP
 xnBa6aewE91PKBj+/djv6rqOk3JjwcgPWTQZViNwfFaGPgNbUl591WKAlbXzbzc/Iq61
 rcGTXOvc6lsuoJuL+37tuVG3GnKmb9nJEN5HH3/jvev4mW1x6RgIrsuopSyPw2qQUeLT
 4nrCw/XB48RjElJJ9WP0UrB99JF/DlQGcn/HioZdqHFO0QlP94DoSQqecZPJ2m0gDYvg
 +HPdOfscn4D8aQKqkM2J43KwU4l2LVhtFJxR+HAHQxIc0y7iP92FQurvwyKjwS/JAzD3
 m2+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263817; x=1797868617;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u1mj51yk7sOV2IvO/K5twhosuICxB/jbFKaG7WIM8qk=;
 b=Uj/he45oio/+WeJlolxlXY7Icn/8CYpfHfI5Rp6pOyUmuh+kckX1jjDi6qwcQ+sE4a
 WeQAR9UiLuvxoKlQjkAQc7ondhp02Hje6ZwDmQ5fWFU1LDJ5PHsoec3fb0HM+zx7K+m1
 qGBv09RqKXKCtFeWibxQgS8GAZCXqBlj+bOb9960rcGL13k3CDZmjTypz74LciJrS8bY
 OQBOblEQPvXMYts42NQhPppsue71VqovAYNlF/dQsKDijsFnaZVTWZR0u1CjvgBHBNWN
 OkOKhWb0diRl0v8q2VbebfihAmLsGU9HgMd7DLDl8udgwW7HL6+7+nFfsOQi9Re2i/en
 JSYQ==
X-Gm-Message-State: APuU4Z+oPOijZyCHSISD/sAG8xnHX+tJMXMz5yD4YR2+OxWIgoJU9Gid
 LGG2VEqPfyQxTb0fnlYUgLubxNwynkbZZ1KYM6JGKo6cnJOQya092Omjaa8a8m7icAE=
X-Gm-Gg: AZFdTZdGCPmQv8c+e9+XfiJ1uvZ7Sksdh4SbpHHFl1/n3ZiUIZ0k52V6cVhSnb8gbfa
 rG7QQhLhADxsv8yp/0dQLpySBFHVGZA3+kLJ9JBI9y308WMibD8EyqB9rqcrtvqNotfOoP4Cumx
 mVwsH0Tw8PU+Nd1F8OrmGSz9MBvNBlJWOGTyP9x2cZr0cBreC3Rmtq6cjgjuv3tOLzCqcbdsQFR
 8tcqSUcV9zAWkCkPk6cOHxipvqkFbmMUYtIHJ5BbxlLNxbskrigwYzs/G7aEynJnqZd20DxP1bb
 svFh8DDjek2X6IcHeikkMor+JNVlk3uGLDOvN7Zs9z4Na9Q4fFgxTvISCdngqrtHrSWqxjc2XK0
 AgTfoz/uPv2OBNLjRur+B5c5En7kHt09puQ9QLRXFqhluvoaS/eUKZXucKQgtiY/D5KxuL88McV
 FnBNXVIJgJVGiYd1nf056hft6AbD2aaoiV4BFYodY52Tl3MZTbjLDL13uBzGmxyrnJgVUPPuH3X
 72065//nJbCzP9i3l7lPf/lSP7e/2H3gWKnCep6WECj/O0wzaw7vr3RcAD9f3PiOWrblH8Pv1TY
 o5p4hnGHiFFhJzgcbvpZpHWjvwsE
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id
 5b1f17b1804b1-4bc34d87addmr126107605e9.26.1797263817559; 
 Mon, 14 Dec 2026 07:56:57 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209425sm10831986f8f.10.2026.12.14.07.56.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:56 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id AA3F35F92E;
 Mon, 14 Dec 2026 15:56:55 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 0/9] AI Agent Skills for QEMU
Date: Mon, 14 Dec 2026 15:56:46 +0000
Message-ID: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There have been a fair number of changes since I posted the last
version. Firstly I dropped the mail thread skill because the agents
are perfectly capable of finding threads without guidance.

In fact for a lot of the skills its getting marginal if they help. I
have added a bunch of evals to each skill and the results on some of
them are attached to the commits and at least for those there are some
gains to be made.

The skill that sees the most use and has seen the most change in the
issue triage helper. I've recently asked it to be better at checking
for dupes which has identified a number of related issues during
triage. This is especially helpful for confidential issues as the
submitter usually can't see anything else. See the revision comments
bellow the --- for more details.

One other thing that has been asked for is guiding agents to avoid
inventing their own test harnesses. The issue helper has this but its
main focus is pulling issue details down from the tracker and setting
up for fixing the bug. We could usefully expand the trigger for the
issue helper or maybe have a new skill for building test cases. I
didn't look at an issue reporting skill because we don't want to
encourage automatic reporting of issues.

Please test and feedback if the skill are helpful with your
agents/harnesses.

Alex.

v5:
  - add evals to all skills
  - see individual commits for details

v4:
  - roll-up policy update patch with review feedback
  - caveman all the skills
  - teach triage about versions
  - various tags

Alex Bennée (9):
  docs/devel: fix the escaping in the llm-usage docs
  scripts/expand-macro.py: helper script exploding macros
  .agents/skills: add qemu-code-explorer skill
  .agents/skills: add qemu-build skill
  .agents/skills: add qemu-testing skill
  .agents/skills: add qemu-code-reviewer skill
  .agents/skills: add qemu-issue-helper skill
  .agents/skills: add qemu-issue-triage agent skill
  MAINTAINERS: add a section for AI agents

 MAINTAINERS                                   |   6 +
 docs/devel/llm-usage.rst                      |   8 +-
 .agents/skills/qemu-build/SKILL.md            |  61 ++++
 .agents/skills/qemu-build/evals/evals.json    |  25 ++
 .agents/skills/qemu-code-explorer/SKILL.md    |  84 ++++++
 .../qemu-code-explorer/evals/evals.json       |  25 ++
 .agents/skills/qemu-code-reviewer/SKILL.md    |  67 +++++
 .../qemu-code-reviewer/evals/evals.json       |  40 +++
 .agents/skills/qemu-issue-helper/SKILL.md     |  76 +++++
 .../skills/qemu-issue-helper/evals/evals.json |  25 ++
 .agents/skills/qemu-issue-triage/SKILL.md     | 230 +++++++++++++++
 .../skills/qemu-issue-triage/assets/labels.md | 173 +++++++++++
 .../skills/qemu-issue-triage/evals/evals.json |  24 ++
 .../scripts/get_supported_versions.py         | 138 +++++++++
 .../qemu-issue-triage/scripts/update_issue.py | 234 +++++++++++++++
 .../scripts/update_labels.sh                  |  17 ++
 .agents/skills/qemu-testing/SKILL.md          |  70 +++++
 .agents/skills/qemu-testing/evals/evals.json  |  35 +++
 .gitignore                                    |   1 +
 scripts/expand-macro.py                       | 274 ++++++++++++++++++
 20 files changed, 1609 insertions(+), 4 deletions(-)
 create mode 100644 .agents/skills/qemu-build/SKILL.md
 create mode 100644 .agents/skills/qemu-build/evals/evals.json
 create mode 100644 .agents/skills/qemu-code-explorer/SKILL.md
 create mode 100644 .agents/skills/qemu-code-explorer/evals/evals.json
 create mode 100644 .agents/skills/qemu-code-reviewer/SKILL.md
 create mode 100644 .agents/skills/qemu-code-reviewer/evals/evals.json
 create mode 100644 .agents/skills/qemu-issue-helper/SKILL.md
 create mode 100644 .agents/skills/qemu-issue-helper/evals/evals.json
 create mode 100644 .agents/skills/qemu-issue-triage/SKILL.md
 create mode 100644 .agents/skills/qemu-issue-triage/assets/labels.md
 create mode 100644 .agents/skills/qemu-issue-triage/evals/evals.json
 create mode 100755 .agents/skills/qemu-issue-triage/scripts/get_supported_versions.py
 create mode 100755 .agents/skills/qemu-issue-triage/scripts/update_issue.py
 create mode 100755 .agents/skills/qemu-issue-triage/scripts/update_labels.sh
 create mode 100644 .agents/skills/qemu-testing/SKILL.md
 create mode 100644 .agents/skills/qemu-testing/evals/evals.json
 create mode 100755 scripts/expand-macro.py

-- 
2.47.3


