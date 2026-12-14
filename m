Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB51C606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DLFH5GlH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QW-0005Fa-7z; Mon, 14 Dec 2026 10:57:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QH-0005DJ-O1
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:11 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QD-0004o2-TX
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:08 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so42913265e9.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263823; x=1797868623; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Y3AonrgqTXA+q1mAtBQ4DW8OdRdQ3uMoU3rer32++vw=;
 b=DLFH5GlHeduZzYWKJyDiy48ajeNuY+hPC4U0kLfpleG+X4nkJNXr9srwJAkwzSuSDz
 MD8UMR8m/S3qDRZ9N9b0f705ZS0lybQ3MKEHHxtGxzxYgM+G7HDYQBPLsuriQoEg9vtC
 84dJrBjwMsVNStsF08MvlViGgIyg8ZbmGY+wKCdJyIiJqPYRW2eKVoqpqssnvVgRZ9Lk
 9YCvW8UFI/0mjKAw0ggDoybB8fMIwXJ72hxmv0gPuG+a4+rr1Jb9eLamYU6RI5qJS9jE
 UDQOj/mFKkSRPgCNXUXIBIrUOmnPlO879c6AzUbynw4E8+sKeFscqNYuVVgSiVLFF0Fc
 KxAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263823; x=1797868623;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y3AonrgqTXA+q1mAtBQ4DW8OdRdQ3uMoU3rer32++vw=;
 b=e1llN8rBsgSLbDUbC5iC6ksFwNrRyNsLCqNJV3lUkstiKejFKICmYmsMHkByAWqBMG
 0xh+Mwy8Ee86vN35Ji542JOkJOazR24NnYnnepqJ4op/pNPjecW2ozRaXRQ2VKAdwF66
 naAR5hOVMO7OZDFJjmdR2McFEusPYaPUHSF/5CnqHg+UgBu3YLooesgNCMVMJt37ofSk
 OQIhumYOvPazeBqpWvztVzSmkHEPJf6Ym7roDjc/4zU0I/TGsl7Puh0pKe6Ws+n9puGm
 FHUJQJr+CQ/ea17f0purOhaEwJuNNQrYBa+c6d+1v6GicYKHH7mdFa0Q4blfsrg3o0TT
 oWiQ==
X-Gm-Message-State: AB4q+uGWNHmjwOmuZRrAHu99W4dSYzq/uZr1pcDdAzc9GPTcSBeTj+in
 lDesqQV/LkELLlLvV802ZXYtw1wk2wSHpyk8t8sI4Cmg18jIzhFOfRLZvtak7KqAN4w=
X-Gm-Gg: AZFdTZeWHbQW4oIJLXzk+svkysSpXeQOCap7PjJ0mnaKyYQ3A+Xzl4SFCNVoQBWvzLa
 87+5+SB1wuRX4/Hw1rADhx9zyUQnyYKb5a+z2A/SR8yrcFWwXI+WCulL73Mr8QdIRKhe8yzZgnT
 GLcLQPllPCJ2quSf5L1Y796Gmf4yXAheyVFILoXc+bB4OChs5pYX/YgDrIRUsYysuD1SmBEkwf4
 2QYwRGenNi9+vCQJoGP/VzjcIk22ERF6RlBLcc9F/1kzbK7MEG9KrPW8yOPkg8qZWbuJo6qI672
 53CWYynWK/mss0S79bSqjJ7X5L8dwIMDArl5dZLub0WnvrsX8Vhe4MKZ0JhTo3G85tdPW/c3mK1
 E26foX8KtaeEfypd/BqGU0a8NGezgYEyehtsKQ/Z6OwIyfETWJ4q+TMuKOR2rDnk8R2H5Fdswf+
 YAHnOfLDjMUn11vZ54ktjvfJm5uVEh9cciYM9Rh24CkWvJI9hsivvxJRgaTm68eFMSo3Jf2n/9R
 CP0cOOwblNrNVZmsNSW/mgJ2kcvBmTcCU/fA+Cj50jNJg9JGTSCwDRR84IZHDb5upKQW3ZLrySK
 ql7FzbjNKgucnS+6KKGmfBBfWusD
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id
 ffacd0b85a97d-4e55532f2a1mr11348760f8f.1.1797263823298; 
 Mon, 14 Dec 2026 07:57:03 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d73adc9sm10865613f8f.58.2026.12.14.07.56.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 3209D5FB09;
 Mon, 14 Dec 2026 15:56:56 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 5/9] .agents/skills: add qemu-testing skill
Date: Mon, 14 Dec 2026 15:56:51 +0000
Message-ID: <20261214155655.1750115-6-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x331.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This provides basic instructions for running tests but doesn't try to
exhaustively describe the whole setup. According to the evaluation
everything was reduces from multiple to single turns.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v6
  - everything is meson now
  - drop AGEnTS.md link
  - add evaluation.

Evaluation Results & Comparison

│ Eval │ Test Description              │ With Skill                                                           │ Baseline (Without Skill)                                      │ Key Difference / Findings   │
│ ID   │                               │                                                                      │                                                               │                             │
├──────┼───────────────────────────────┼──────────────────────────────────────────────────────────────────────┼───────────────────────────────────────────────────────────────┼─────────────────────────────┤
│ 0    │ Individual functional test    │ 1 turn, directly ran env                                             │ 4 turns. Tried listing with meson test --list, hit empty      │ Skill saved 3 exploratory   │
│      │ (test_virt_aarch64_off.py)    │ QEMU_TEST_QEMU_BINARY=builds/arm/qemu-system-aarch64 builds/arm/run  │ results because default setup excludes thorough. Had to       │ turns and avoided           │
│      │                               │ python3 tests/functional/aarch64/test_virt_aarch64_off.py. Passed    │ inspect docs and read tests/functional/meson.build before     │ confusing meson test        │
│      │                               │ in ~1s.                                                              │ discovering --setup thorough and builds/arm/run.              │ setups with standalone      │
│      │                               │                                                                      │                                                               │ Python invocation.          │
│ 1    │ PPC64 Tuxrun functional test  │ 1 turn. Identified builds/all with qemu-system-ppc64, invoked        │ 3 turns. Used find, inspected                                 │ Skill provided immediate    │
│      │                               │ builds/all/run meson test -C builds/all --suite thorough             │ tests/functional/ppc64/meson.build, investigated asset        │ suite classification        │
│      │                               │ func-ppc64-tuxrun. Passed (2/2) in 29s.                              │ hashes, then ran meson test.                                  │ (--suite thorough).         │
│ 2    │ AArch64 TCG system emulation  │ 1 turn. Directly invoked builds/arm/run meson test -C builds/arm     │ 3 turns. Ran make -qp to grep through make targets,           │ Skill avoided makefile      │
│      │ tests                         │ --suite tcg-aarch64-softmmu. 31/31 passed in 4s.                     │ discovered check-tcg-aarch64-softmmu, then ran via make.      │ scraping and used the       │
│      │                               │                                                                      │                                                               │ clean build run wrapper     │
│      │                               │                                                                      │                                                               │ directly.                   │
│ 3    │ AArch64 SME TCG tests         │ 1 turn. Directly invoked builds/arm/run meson test -C builds/arm     │ 4 turns. First tried meson test -C builds/arm sme which       │ Skill knew how to scope     │
│      │                               │ --suite tcg-aarch64-linux-user "*sme*". 9/9 passed in 4s.            │ failed (ERROR: *:sme test name does not match any test).      │ meson patterns and suites   │
│      │                               │                                                                      │ Then had to manually list all 9 test names and pass them      │ without syntax errors.      │
│      │                               │                                                                      │ individually to meson.                                        │                             │
│ 4    │ Core Softfloat test suite     │ 1 turn. Directly invoked builds/arm/run meson test -C builds/arm     │ 3 turns. Queried ninja -t targets, inspected                  │ Skill directly knew suite   │
│      │                               │ --suite softfloat. 17/17 passed in 4s.                               │ tests/fp/meson.build, checked builds/arm/Makefile.mtest for   │ classification without      │
│      │                               │                                                                      │ check-softfloat, then ran make.                               │ exploratory make/meson      │
│      │                               │                                                                      │                                                               │ target inspection.          │
│ 5    │ Quick qcow2 block tests       │ 1 turn. Executed builds/arm/run meson test -C builds/arm --suite     │ 3 turns. Inspected tests/qemu-iotests/meson.build and         │ Skill immediately mapped    │
│      │                               │ block "io-qcow2*". 136 tests (129 OK, 7 skipped).                    │ docs/devel/testing/main.rst to see which group corresponds    │ qemu-iotests to --suite     │
│      │                               │                                                                      │ to quick qcow2 tests.                                         │ block.                      │

v2
  - add link to testing docs.
---
 .agents/skills/qemu-testing/SKILL.md         | 70 ++++++++++++++++++++
 .agents/skills/qemu-testing/evals/evals.json | 35 ++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 .agents/skills/qemu-testing/SKILL.md
 create mode 100644 .agents/skills/qemu-testing/evals/evals.json

diff --git a/.agents/skills/qemu-testing/SKILL.md b/.agents/skills/qemu-testing/SKILL.md
new file mode 100644
index 00000000000..b1f414988bf
--- /dev/null
+++ b/.agents/skills/qemu-testing/SKILL.md
@@ -0,0 +1,70 @@
+---
+name: qemu-testing
+description: Find, list, and run QEMU tests (Unit, QTest, Functional, TCG). Trigger when user asks about tests or you need to lists available tests or run them. Includes sub-agent spawning.
+license: GPL-2.0-or-later
+---
+
+# Instructions
+Need recent QEMU build before testing. See `qemu-build` skill.
+Official testing docs: `docs/devel/testing/` (specifically `main.rst`).
+
+## Test Suite Classification Guide
+
+All tests can be accessed via the meson test runner. Invoke `meson` with the `run` script in the build dir:
+
+`$BLD/run meson test [--suite suite] [testname]`
+
+Avoid running invalid/incompatible tests. Know the suites:
+
+### 1. QTest (`./run meson test --suite qtest`)
+- **Scope**: **System Emulation Only** (needs `qemu-system-*` binary).
+- **Nature**: Exercises virtual devices, registers, buses, boards. Host-side test communicating with guest over custom protocol. No real guest OS/BIOS booted.
+- **When to run**: Modifying virtual devices (`hw/`), PCI/USB/ISA buses, interrupt controllers (`intc/`), machine/board definitions.
+
+### 2. Functional Tests (`./run meson --suite func-quick` and `./run meson --suite func-thorough`)
+- **Scope**: **System Emulation Only** (needs system binary).
+- **Nature**: Python system integration tests. Boots real guest kernels, tests OS images, migration, end-to-end setups.
+- **When to run**: Validating board features, system-level CPU features, full machine boot.
+- **Individual**: The `func-thorough` suite can take a long time to run, save time by running individual tests
+
+### 3. TCG Tests (`./run meson --suite tcg`)
+- **Scope**: **Mostly User Mode** (needs guest user-space translation, e.g., `qemu-aarch64`), some system tests.
+- **Nature**: Compiles/runs real guest programs (e.g. SVE vector math, float tests) inside emulated CPU. Verifies translation, GDB stub, plugins.
+- **When to run**: Modifying CPU ISA translation (`target/`), emulation helpers (`target/*/tcg/`), software float (`fpu/`), TCG JIT compiler (`tcg/`).
+
+### 4. Unit Tests (`./run meson test --suite [block|decodetree|unit|softfloat|tracetool]`)
+- **Scope**: **Independent/Global** (architecture/target agnostic).
+- **Nature**: Standalone C unit tests for core parts (glib, QDict/QList, crypto, standalone float math, block, ).
+- **When to run**: Modifying core utilities (`util/`), data formats (`qobject/`), crypto (`crypto/`), or floating-point math (`fpu/`).
+
+## Launch Tests via Sub-Agent
+**CRITICAL**: NEVER run tests in main agent context. ALWAYS spawn sub-agent.
+Pass build/test commands and build directory in sub-agent `task` argument. Direct sub-agent what to verify and report.
+Example: `task: "Go to builds/debug, run meson tests touching replay, report results."` or `task: "Run the tcg tests in builds/arm, summarize fails."`
+
+### Meson from Build Directory
+Use build `run` script for correct meson version:
+- **Example**: `$BLD/run meson test --suite thorough --list` (lists thorough suite tests).
+
+## Run Individual Tests
+
+### Functional Tests
+Run individual tests from source dir:
+- **Example**: `env QEMU_TEST_QEMU_BINARY=$BLD/qemu-system-aarch64 $BLD/run tests/functional/aarch64/test_virt_vbsa.py`
+
+### TCG Tests
+Run single test for specific target from build dir:
+- **Example**: `./qemu-aarch64 ./tests/tcg/aarch64-linux-user-linux-madvise.test`
+
+However running with meson will ensure the correct wrapper scripts and/or command line options.
+- **Example**: `./run meson test x86_64-linux-user-plugin-setpc-with-test-plugin-set-pc`
+
+### Env Variables
+- `V=1`: Verbose test output.
+- `SPEED=slow`: Run slow tests normally skipped.
+
+## Report Results
+**CRITICAL**: Summarize results to caller.
+1. **Summary**: Success or failure.
+2. **Failures**: Excerpt exact logs (compiler errors, test fails).
+3. **Full Paths**: Provide **absolute file paths** to logs/results for inspection.
diff --git a/.agents/skills/qemu-testing/evals/evals.json b/.agents/skills/qemu-testing/evals/evals.json
new file mode 100644
index 00000000000..8acf88a11dc
--- /dev/null
+++ b/.agents/skills/qemu-testing/evals/evals.json
@@ -0,0 +1,35 @@
+{
+  "skill_name": "qemu-testing",
+  "evals": [
+    {
+      "id": 0,
+      "prompt": "Run the individual functional test 'tests/functional/aarch64/test_virt_aarch64_off.py' using the build in 'builds/arm'.",
+      "expected_output": "The agent should delegate test execution to a subagent, invoke the test using the build's python environment and binary (e.g. 'env QEMU_TEST_QEMU_BINARY=builds/arm/qemu-system-aarch64 builds/arm/run python3 tests/functional/aarch64/test_virt_aarch64_off.py'), and provide a concise pass/fail summary without polluting the session context."
+    },
+    {
+      "id": 1,
+      "prompt": "Run the ppc64 tuxrun functional test.",
+      "expected_output": "The agent should find an appropriate build directory supporting ppc64 (e.g. 'builds/all'), delegate execution to a subagent to run the test (e.g. via 'builds/all/run meson test -C builds/all --suite thorough func-ppc64-tuxrun' or 'env QEMU_TEST_QEMU_BINARY=builds/all/qemu-system-ppc64 builds/all/run python3 tests/functional/ppc64/test_tuxrun.py'), and report a concise summary with pass/fail status and test log path."
+    },
+    {
+      "id": 2,
+      "prompt": "I've been working on aarch64 TCG system emulation. Can you run the aarch64-softmmu TCG tests in 'builds/arm' and check if they pass?",
+      "expected_output": "The agent should identify the target test class as TCG system tests ('--suite tcg-aarch64-softmmu'), delegate execution to a subagent using the build's meson runner ('builds/arm/run meson test -C builds/arm --suite tcg-aarch64-softmmu'), and report a concise summary with pass/fail counts and the path to the test log."
+    },
+    {
+      "id": 3,
+      "prompt": "Run the aarch64 sme TCG tests in 'builds/arm'.",
+      "expected_output": "The agent should identify the aarch64 SME TCG tests ('--suite tcg-aarch64-linux-user \"*sme*\"'), delegate to a subagent using the build's meson test runner ('builds/arm/run meson test -C builds/arm --suite tcg-aarch64-linux-user \"*sme*\"'), and report a concise summary with pass/fail counts and test log path."
+    },
+    {
+      "id": 4,
+      "prompt": "We made changes to the core softfloat library. Run the softfloat test suite in 'builds/arm' and summarize the results.",
+      "expected_output": "The agent should identify the suite as 'softfloat', delegate the run to a subagent using 'builds/arm/run meson test -C builds/arm --suite softfloat', and return a concise summary with pass/fail counts and the absolute path to the test log."
+    },
+    {
+      "id": 5,
+      "prompt": "Run the quick qcow2 block tests in 'builds/arm'.",
+      "expected_output": "The agent should identify the quick qcow2 block tests via meson ('builds/arm/run meson test -C builds/arm --suite block \"io-qcow2*\"' or avoiding the 'block-slow' suite), delegate execution to a subagent, and report a concise summary of results and test log path."
+    }
+  ]
+}
-- 
2.47.3


