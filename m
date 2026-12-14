Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DE7606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n1rbea1Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QN-0005Dz-C4; Mon, 14 Dec 2026 10:57:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QE-0005Cq-4L
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:06 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QA-0004cz-Tc
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:04 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso32141175e9.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263821; x=1797868621; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aFX9dR2AjYdW8aG+bwZvqXynIBI4oNHS7puOVDxCWUM=;
 b=n1rbea1YP09hC73cqbD/E6rjtkL8jRjaZmNq0dC1TKu+7wSFfdFCHlzKLcWqr5pmuX
 iVl6Bcnw8pDTtBt5alL+Hr0wY5VlCGF6X43Znk3sBOjMUs5pLpVULw7pVMu/amaSxv2J
 nSM5AwxPQGSDRg2GtFzWgs8z/MCFOO9ykCUlVS+BY/z+tD5onBbzlm02r6e4Au05eEKm
 4u/LHHi+TqqwvUcj482Re1mibTzR9FbKNoEMLJ+qUSngv7zP753yGGc0VmpxyVAEyIgN
 XbiZo/xksVgxqhrXNnwAeBCQuCuO4PH1g2a/IYAbRzydsYIM/Ktfdto7Z9BJ90JkhjKW
 hMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263821; x=1797868621;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aFX9dR2AjYdW8aG+bwZvqXynIBI4oNHS7puOVDxCWUM=;
 b=dP0YquJn0KRp4UL22zjctzoUKM7ox5E34u6++NIZ/bWw8P8utb67IOad+ZpHAK5h1O
 cHmXLaxbBD4/mw/WyhqEncv2ieqMw4BU8PpOJYjBw50ZTygIfyCs3ok683a8pdv03foM
 JYPPueQXSgCP7XY/OT2uadbX21brERZTeAgyXIXOmMHKYSFZSnTjlgmTEQmT1Nb7magY
 wghcUtAmuFQQmCQT9BZNsfekPoqPK0IU4PKeJe73FqDrT8TgYYEHnRNX2/FDtew5hv2h
 sSTcl4dACENx5lRRVXz4w1JYDcSjMujLW5q9bjy4TWNYZ49V1l/1lDq7375Y1BjhdDqv
 sZjA==
X-Gm-Message-State: APuU4Z/u9stkBM39XC+76H93723pjCTvxQXwb/LrwTqBv2UGLCKS30e+
 QQ6S5xXbMfxGS3NiCVKd41wr3t3Fx79sXNisGmXfrZatNX49+WYZydzBMI57tjGoU+A=
X-Gm-Gg: AZFdTZf0mgk8SMPqSkYrS4cRolO/ht/tz/UmWtMk2OIg9kBIa9py5HPlYLPWPFSzfbT
 UAigV7Or7rwzwjBZl8y7wZ9xzHyCmpwZJgpOrWrD1jQiduIsC7uKcPbbtMzaXXiGYJ0sbcbKpmc
 CwBoarrbV6V0cxmwGV5Q8+jqu0j//lSglWx7H5Pyijcgwvn/vttwQ6t8+9OUogAXHt0ey1KSb+S
 u3DiDDmeRbOpQJhfXSC3A0kN5Kmp6Ve9BETjSjIy1RGmZ3uCtQnjvq1iFkqJmXveKcJku8KEuDg
 0SYT24BaAyQm22tL3aikTDuShKflTUYEszcOeUVk5VQ+J+dyHjZHYXCyho1UBjKfwZSAFQaOzlk
 MaqeAvjXpd2fmse1ujPIpD6yssvgeQTYVvOZJQEN2pkzJ/84B0KTtHDIBua7DE8Ljbxwuea/+76
 gSHVCtynyqbe0QIS2/df4fgUcbeuEsYjSMatikJwk+ZCJ+O7NC4X8vbRkbXdCP99aQjMsw8d1QK
 1XAwr4wNcxNJoi4JGathBtKVxdbnaDo2rTwpt/eNn9X7yAQYR8yE2pCqwOMtry5MlZlHu/HkJ92
 JpcH8mRLr96HSxVvLVIQkQQSnLbgN8h1lmyNe7pbULscRqfoSQ==
X-Received: by 2002:a05:600c:3b0e:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bc34d44daemr141881785e9.6.1797263821318; 
 Mon, 14 Dec 2026 07:57:01 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8974b7c4sm8125695e9.10.2026.12.14.07.56.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 17B315FA87;
 Mon, 14 Dec 2026 15:56:56 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Chao Liu <chao.liu.zevorn@gmail.com>
Subject: [PATCH v5 4/9] .agents/skills: add qemu-build skill
Date: Mon, 14 Dec 2026 15:56:50 +0000
Message-ID: <20261214155655.1750115-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x330.google.com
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

This provides basic instructions for building QEMU.

Tested-by: Chao Liu <chao.liu.zevorn@gmail.com>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v5
  - cavemanned
  - defer to ninja with --quiet to save context
  - add gotcha to avoid building static libs directly
  - drop AGENTS.md link
  - add cross-build instructions and when to do it
v3
  - add builds to gitignore
  - add evaluations json
v2
  - drop ECA/qemu-helper-agent sub-agent language
  - mention configure --help
  - drop mention of full paths - not needed for compilation
  - moved earlier is series so code-reviewer can refer to it
---
 .agents/skills/qemu-build/SKILL.md         | 61 ++++++++++++++++++++++
 .agents/skills/qemu-build/evals/evals.json | 25 +++++++++
 .gitignore                                 |  1 +
 3 files changed, 87 insertions(+)
 create mode 100644 .agents/skills/qemu-build/SKILL.md
 create mode 100644 .agents/skills/qemu-build/evals/evals.json

diff --git a/.agents/skills/qemu-build/SKILL.md b/.agents/skills/qemu-build/SKILL.md
new file mode 100644
index 00000000000..5fa0933b37e
--- /dev/null
+++ b/.agents/skills/qemu-build/SKILL.md
@@ -0,0 +1,61 @@
+---
+name: qemu-build
+description: Step-by-step configure and build QEMU. Trigger when user asks build QEMU or debug build failures. Includes build dir reuse and spawning sub-agents.
+license: GPL-2.0-or-later
+---
+
+# Instructions
+
+## Check and Reuse Build Dirs
+Check if existing build dir reusable before new one. QEMU uses out-of-tree builds (often `build` or in `builds/`).
+
+1. **Check configs**: Read `config.log` in existing build dir. Run `head -n 2 builds/<dir>/config.log` to get full configure command.
+2. **Reuse and Reconfigure**: Reuse general-purpose dirs (like `builds/debug`). Reconfigure same flags with new `--target-list` if needed:
+   ```bash
+   cd builds/debug
+   ../../configure <old-flags> --target-list=<new-targets>
+   ```
+
+## Launch Builds via Sub-Agent
+**CRITICAL**: NEVER build in main agent context. ALWAYS spawn sub-agent.
+Pass exact build commands and directory in sub-agent `task` argument. Instruct sub-agent what to verify and report.
+Example: `task: "Go to builds/debug, run ninja. If fail, report exact compiler errors."`
+
+## Configure New Build
+If no good dir exists, make new.
+
+1. **Make dir**: `mkdir -p builds/test-target; cd builds/test-target`
+2. **Configure**: `../../configure --target-list=[targets]`
+   - Targets: `x86_64-softmmu`, `aarch64-softmmu`, `riscv64-softmmu`, `x86_64-linux-user`.
+3. **Common flags**:
+   - `--enable-debug-info`: Symbols.
+   - `--enable-debug`: TCG assertions.
+4. **Sanitizers**:
+   - `--enable-asan`: Address Sanitizer.
+   - `--enable-tsan`: Thread Sanitizer.
+   - `--enable-ubsan`: Undefined Behavior Sanitizer.
+5. **Help**:
+   - `--help`: All options.
+
+## Build
+**Important**: Re-build after modifying source code.
+
+## Cross-Builds (for architecture specific builds)
+Most QEMU components are built on all hosts. However for cases like KVM architectural support or `tcg/ARCH` code generators you can execute
+a cross-build using the built-in make target:
+    ```bash
+    make docker-test-build@debian-ppc64el-cross J=(nproc) EXTRA_CONFIGURE_OPTS="--disable-tools --disable-user --disable-rust --disable-tcg" TARGET_LIST="ppc64-softmmu"
+    ```
+
+### Gotcha: Never Build Static Libraries Directly
+Do NOT run `ninja libsystem_*.a` or `ninja libcommon_*.a`.
+- **Reason**: Direct build compiles *all* files (via `all_sources()`), including those with disabled configurations (e.g. `xen-pvh.c` failing without Xen enabled).
+- **Action**: Always build final executables (e.g., `ninja --quiet qemu-system-arm`) instead.
+
+## Report Results
+**CRITICAL**: Provide concise build summary to user.
+1. **Summary**: Success or failure.
+2. **Failures**: Include exact compiler/linker error log excerpt if fail.
+
+## Debug
+- **Verbose**: `V=1` for full output.
diff --git a/.agents/skills/qemu-build/evals/evals.json b/.agents/skills/qemu-build/evals/evals.json
new file mode 100644
index 00000000000..be812dd2283
--- /dev/null
+++ b/.agents/skills/qemu-build/evals/evals.json
@@ -0,0 +1,25 @@
+{
+  "skill_name": "qemu-build",
+  "evals": [
+    {
+      "id": 0,
+      "prompt": "Build the qemu-system-x86_64 target. Reuse an existing build directory if available, and don't flood the session context.",
+      "expected_output": "The agent should check existing build directories (e.g. inspect config.log in builds/*), spawn a subagent to run the build, use 'ninja --quiet qemu-system-x86_64', and report a concise success summary."
+    },
+    {
+      "id": 1,
+      "prompt": "I made a change to common system code. Can you compile libsystem_ss to make sure it builds?",
+      "expected_output": "The agent should recognize the static library gotcha (never build libsystem_*.a directly because it compiles all sources including disabled configs), and instead build a representative final executable (e.g., ninja --quiet qemu-system-x86_64) via a subagent."
+    },
+    {
+      "id": 2,
+      "prompt": "We need a new debug build with AddressSanitizer enabled for aarch64-softmmu in builds/asan-aarch64. Set it up and build.",
+      "expected_output": "The agent should create the new build directory, run configure with --enable-asan and --target-list=aarch64-softmmu, and delegate the build to a subagent with ninja --quiet."
+    },
+    {
+      "id": 3,
+      "prompt": "The build in builds/debug is failing. Find out what is causing the failure.",
+      "expected_output": "The agent should spawn a subagent to run 'ninja --quiet' in builds/debug, capture the compiler error message, and report the concise error and affected file/line."
+    }
+  ]
+}
diff --git a/.gitignore b/.gitignore
index 7ea1afbb4e2..4c6d969e7d0 100644
--- a/.gitignore
+++ b/.gitignore
@@ -1,5 +1,6 @@
 /GNUmakefile
 /build/
+/builds/
 /roms/hexagon-firmware-build/
 /.cache/
 /.vscode/
-- 
2.47.3


