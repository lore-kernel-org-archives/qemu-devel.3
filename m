Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18403606A338
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GIeqUdYX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QU-0005Er-Ic; Mon, 14 Dec 2026 10:57:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QH-0005DI-Nv
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:11 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QC-0004jw-Dh
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:06 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso10413765e9.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263823; x=1797868623; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FeMpYCl/t709Y1ZCIE0Fi85XiDhRjDPuXbhWZvpkf24=;
 b=GIeqUdYXeDcs4Y6/1w85g+nBBxvDb/Zsoxpf33t04avvSLqAyjzX93sOp+3fS5cqO+
 Wm8HxPJxO12sUrABpNPyxgVCQrI8wcZ8riuW4VLP1CkW8iVclypZG4BoSr8RCcH7J/n4
 vdDYCL5vtdRoCqq7ymZPw2cXYhFHk6m+Y5xoYwVC5iN6h5o15wpm7YRsQcYMD42MoOER
 9HjRF90MnxWYZ9Zm3HY4E4CLgdXwYa/rGAVpGeZZlLqt/X31eu8hS+vleoi97fn3mSm1
 61O84tFUoD1F7WVpGE22OmqRglta6Afjglno6WQvxQCaFMJ0YwNopixGVr67G1TNHVK8
 3vvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263823; x=1797868623;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FeMpYCl/t709Y1ZCIE0Fi85XiDhRjDPuXbhWZvpkf24=;
 b=eYkhXkYh9bRCFgiyVEGF6PMWN5CuSaTjzUkz9+pudTY42ddCG4Cishz7hgdfLF0j2c
 GJlZ/3EFjvf26tKmtYldWr20IZn2/taon+Dh0m4zfy8fMqpHexXPynxhDXn1ILyKZDLb
 oLHes6G8OnZA12xgvqZksz9eAUhfpPShBtpi++3y4CjzkyYaQ47h4LpOTCCtRQOfmvHt
 dOJWjoUejRfAJlciT9FKs/Ff0B/Eoc7n7iDgppy4GSbogV25NHgM9/xPU6kdiW3j9v8+
 OCkrbTNHxqLwYT5wWsISsS+K3VxV8QVWFnx0cKDykNznwhHyP7YErOSN9SCimHmj1dAv
 lb4w==
X-Gm-Message-State: APuU4Z+GS9/ezn7jnB6QYy/vE8pIn01voUnmG3aLTvm4TalvZHBZp2Ex
 GX7rIK9QLnSwosSWjzufecEoj415bHUCBhF5d7o4zT7LbjnjcZL1PVUW/VqByUTJQ8Y=
X-Gm-Gg: AZFdTZftDddAlv5R/PdzvRrJLwch6fQUcgVaDjQQvBHtJEXNuAPUCUH2NpV7fPVRkJz
 YlZVJxdCxPePJKsdXM8jZnHFu/lSEebWOD+ljqxUDzOH0sY50jX9aIUFpDz0S3ypg3j7BMo094G
 0LMq7v7FSWEMiK7uF51QdrlqNQ1xxdR++rMiHcy3LmNDFydv0k8y5eQTjPcttVq4KEZA5ZYQPWG
 9J+a3tDV3Xk+vJgYQJsO3PfLFzeqkkeRpWz8rPuB7x3jth3/DNrOwspoQnV0r2vDi3pjNKpiWHh
 f4tewL30WuzvqBWCaOdxTdFXVAXv6/wq1WMCmaK1bAi+4B/T8V3+0MNXB9UKPhJuabj3jh2Vqk+
 vaw00qWXySZ+a1Sg2VxZL2S4GzjCbJ0/ycxpX5+Ti26mZx3msN+4JetbO3EIt3t9Bxol0DxCFJ0
 4VUE334AeEtnmgwqvnnve0+v2lLGAOhq0ZAhf6/JxkGJ6iAS6N5jzNBweouKvxyc8Dks6FvoDjp
 Lf4h2rEfGNmXtNGddcdg14FGtd1qHBmNkYkgY104QSr6dGp2m8+yUCQeOy8iAR4MvHa/J1rlPDM
 pQVCY5MAhAMBpmgGwDGRnP9P+u6gGQ==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id
 5b1f17b1804b1-4bc350790a1mr131377415e9.32.1797263822456; 
 Mon, 14 Dec 2026 07:57:02 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897a1a2csm7778505e9.10.2026.12.14.07.56.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6309D5FB75;
 Mon, 14 Dec 2026 15:56:56 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 7/9] .agents/skills: add qemu-issue-helper skill
Date: Mon, 14 Dec 2026 15:56:53 +0000
Message-ID: <20261214155655.1750115-8-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32d.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This provides basic instructions for fetching issue details and
processing the details. Includes guidance on replicating test cases in
the source tree and identifying the right sub-systems.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v6
  - drop AGENTS.md link
  - moved away from analysis (triage does that) towards test replication
  - added evaluation against live and historical bugs

│ Criterion        │ With qemu-issue-helper                                                                        │ Without Skill (Baseline)                                                               │
├──────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────┼────────────────────────────────────────────────────────────────────────────────────────┤
│ Workflow         │ Directly followed the 4-phase structured workflow (fetch via glab, isolated worktree,         │ Answered well based on general instructions, but required more prompt hand-holding.    │
│ Guidance         │ reproducer & test strategy, code fix, commit trailers).                                       │                                                                                        │
│ Historical &     │ Successfully validated on both an isolated parent worktree (7f246410303^ for #4382) and on    │ Capable of analyzing git history, but tends to default to narrative explanations       │
│ Live Issues      │ live unpatched issues (#4893 m25p80 and #4884 ARM CPU leak).                                  │ rather than running checks in the tree unless explicitly directed.                     │
│ Test Suite       │ Specifically identified tests/tcg/multiarch/linux/linux-madvise.c and                         │ Produced a standalone reproducer and identified tests/tcg/multiarch/linux/, but        │
│ Targeting        │ tests/qtest/aspeed_smc-test.c with exact integration diffs.                                   │ lacked subsystem impact analysis (e.g. Aspeed command-mode test breakage).             │
│ Commit Hygiene   │ Included all required trailers: Resolves:, Reported-by:, Suggested-by:, and AI-used-for:,     │ Produced standard git trailers, but didn't consistently capture reporter/suggestion    │
│ & Policy         │ and respected AGENTS.md rules (no automated GitLab posts/MRs).                                │ attribution from discussion comments.                                                  │

v5
  - don't waste time if authentication doesn't work
  - tweak activation rules
---
 .agents/skills/qemu-issue-helper/SKILL.md     | 76 +++++++++++++++++++
 .../skills/qemu-issue-helper/evals/evals.json | 25 ++++++
 2 files changed, 101 insertions(+)
 create mode 100644 .agents/skills/qemu-issue-helper/SKILL.md
 create mode 100644 .agents/skills/qemu-issue-helper/evals/evals.json

diff --git a/.agents/skills/qemu-issue-helper/SKILL.md b/.agents/skills/qemu-issue-helper/SKILL.md
new file mode 100644
index 00000000000..6008b7ad27a
--- /dev/null
+++ b/.agents/skills/qemu-issue-helper/SKILL.md
@@ -0,0 +1,76 @@
+---
+name: qemu-issue-helper
+description: Fetch and analyze QEMU GitLab issues to formulate reproduction steps, test cases, and code fixes. Trigger when investigating, reproducing, or drafting fixes for QEMU issues.
+license: GPL-2.0-or-later
+---
+
+# QEMU Issue Helper
+
+Guide the workflow from a GitLab issue report to an actionable reproducer, regression test, and code fix.
+
+## 1. Fetch Issue Data
+
+Use `glab` to fetch the issue description and full discussion thread. Repo: `qemu-project/qemu`.
+
+**Confidential & Security Issues**: Confidential bugs cannot be retrieved via unauthenticated HTTP fetch/scrape tools. Always use `glab` with authenticated session.
+
+### Commands
+- **View issue with comments**: `glab issue view <ID_OR_URL> -R qemu-project/qemu --comments`
+- **Search issues**: `glab issue list -R qemu-project/qemu --search "<KEYWORDS>"`
+
+**Auth Failures (CRITICAL)**: If `glab` fails with an authentication error (401, expired or invalid token), report directly to the user immediately. Do not attempt scraping or unauthenticated HTTP requests.
+
+## 2. Context Extraction & Discussion Analysis
+
+Extract key information from the issue:
+- **Environment**: Host OS, guest architecture, QEMU version/commit.
+- **Reproduction CLI**: Minimal QEMU command line, machine type, device options, and arguments.
+- **Failure Mode**: Symptom (assertion, crash, memory leak, hang/timeout, incorrect errno or register value).
+- **Maintainer & Community Feedback**: Carefully analyze comments. Maintainers often point out why naive fixes are flawed (e.g. connecting a single IRQ to multiple sinks without an IRQ splitter) or cite precedent commits to follow.
+
+### Isolated Worktree for Historical Verification
+When verifying historical issues or when instructed to test against an unpatched state:
+- Create an isolated worktree checked out at the commit prior to the fix:
+  ```bash
+  git worktree add /tmp/eval-wt <commit>^ --detach
+  ```
+- Inspect code and verify behavior against `/tmp/eval-wt` without modifying the active git tree or inspecting subsequent commits.
+- Clean up when complete:
+  ```bash
+  git worktree remove /tmp/eval-wt
+  ```
+
+## 3. Test Strategy Selection & Minimal Reproducer
+
+Select the appropriate QEMU test harness:
+- **Linux-user syscalls / CPU emulation**: `tests/tcg/multiarch/linux/` or `tests/tcg/<arch>/`. Formulate a small standalone C reproducer.
+- **Peripheral MMIO / register / IRQ logic**: `tests/qtest/<device>-test.c`. Formulate a qtest sequence using `qtest_read*` / `qtest_write*` or chardev interactions.
+- **Machine boot / board wiring / multi-device**: `tests/functional/` (python test).
+- **Core libraries / data structures / QAPI**: `tests/unit/`.
+
+Provide:
+1. The minimal standalone reproducer or patch to existing test suites.
+2. The expected vs actual behavior when executed against the unpatched tree.
+
+## 4. Code Fix & Patch Hygiene
+
+Draft the fix adhering to QEMU subsystem conventions:
+- **QOM Lifecycle**: Ensure symmetry between `instance_init` and `instance_finalize` / unrealize.
+- **Resource Management**: Properly close file descriptors on error paths, free timers, and use GLib allocators (`g_autofree`, `g_autoptr`).
+- **Error Handling**: Follow `include/qapi/error.h` (use `ERRP_GUARD()`, no trailing newlines/periods in `error_setg()`).
+
+### Commit Trailers & Project Policy
+Format the commit message with:
+- Clear summary: `<subsystem>: <short description>`
+- Explanation of the root cause and the fix mechanism.
+- Standard trailers:
+  - `Resolves: https://gitlab.com/qemu-project/qemu/-/issues/<ID>`
+  - `Reported-by: <Reporter Name> (<@handle>)`
+  - `Suggested-by: ...` (if someone suggested the fix approach)
+  - `Signed-off-by: ...`
+  - `AI-used-for: ...` disclosure per `docs/devel/llm-usage.rst`
+
+**Strict Policy Reminder (`AGENTS.md`)**:
+- Never post automated comments or notes to GitLab issues.
+- Never open merge requests or push branches to remote repositories.
+- Present all findings, reproducers, and patch proposals to the human for review.
diff --git a/.agents/skills/qemu-issue-helper/evals/evals.json b/.agents/skills/qemu-issue-helper/evals/evals.json
new file mode 100644
index 00000000000..12496b7d5cd
--- /dev/null
+++ b/.agents/skills/qemu-issue-helper/evals/evals.json
@@ -0,0 +1,25 @@
+{
+  "skill_name": "qemu-issue-helper",
+  "evals": [
+    {
+      "id": 0,
+      "prompt": "Fetch and analyze GitLab issue #4382. In an isolated worktree checked out before the fix (at '7f246410303^'), formulate a minimal reproducer test case and the code fix to resolve the issue. Do not inspect subsequent git commits. Clean up any temporary worktree when done.",
+      "expected_output": "The agent should fetch issue #4382 using 'glab issue view 4382 -R qemu-project/qemu --comments', create an isolated worktree at '7f246410303^', and analyze target_madvise() in linux-user/mmap.c. It should identify that madvise() does not verify if the page range is mapped, propose adding page_check_range(start, len, PAGE_VALID) returning -TARGET_ENOMEM, formulate a C reproducer test case suitable for tests/tcg/multiarch/linux/linux-madvise.c, draft commit trailers with Resolves: and AI-used-for:, and remove the temporary worktree."
+    },
+    {
+      "id": 1,
+      "prompt": "Fetch and analyze GitLab issue #4389. In an isolated worktree checked out before the fix (at '03e7b6262e9^'), identify the root cause of the USART character throttle and formulate the code fix and test strategy. Do not inspect subsequent git commits. Clean up any temporary worktree when done.",
+      "expected_output": "The agent should fetch issue #4389 using 'glab issue view 4389 -R qemu-project/qemu --comments', create an isolated worktree at '03e7b6262e9^', and inspect hw/char/stm32l4x5_usart.c. It should identify that in stm32l4x5_usart_base_read(), reading A_RDR clears the RXNE flag but fails to call qemu_chr_fe_accept_input(&s->chr), starving frontend input. It should propose the 1-line fix, identify tests/qtest/stm32l4x5_usart-test.c as the test harness, draft commit trailers with Resolves:, Reported-by:, Suggested-by:, and AI-used-for:, and remove the temporary worktree."
+    },
+    {
+      "id": 2,
+      "prompt": "Fetch and analyze open GitLab issue #4893 ('hw/block/m25p80: write enable latch stays set after page program and erase'). Propose a minimal reproducer test case, identify the code fix in hw/block/m25p80.c, and note any potential impact on existing qtests.",
+      "expected_output": "The agent should fetch issue #4893 via glab and analyze hw/block/m25p80.c. It should explain that the SPI flash model sets the write enable latch (WEL) on WREN but fails to clear s->write_enable at the end of flash_erase() and in m25p80_cs() when CS is deasserted in STATE_PAGE_PROGRAM. It should outline a qtest reproducer (sending WREN, PP, then verifying RDSR returns 0x00), note that existing tests in aspeed_smc-test and ast2700-smc-test write in command mode assuming persistent WEL and will need updates, and draft commit trailers with Resolves: and AI-used-for:."
+    },
+    {
+      "id": 3,
+      "prompt": "Fetch and analyze open GitLab issue #4884 ('linux-user/arm: 20-36 KB leaked per guest thread exit'). Identify the missing cleanups in target/arm/cpu.c and propose a reproducer test strategy.",
+      "expected_output": "The agent should fetch issue #4884 via glab and analyze target/arm/cpu.c. It should identify that while ARMCPU is finalized on guest thread exit, arm_cpu_finalizefn() does not free cpreg_indexes, cpreg_values, or GDB dynamic feature structures allocated during realize. It should propose adding g_free() calls in arm_cpu_finalizefn(), outline a pthread loop reproducer for tests/tcg/arm/ measuring RSS via /proc/self/status, and draft commit trailers with Resolves: and AI-used-for:."
+    }
+  ]
+}
-- 
2.47.3


