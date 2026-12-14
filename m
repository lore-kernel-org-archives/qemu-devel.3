Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926DB606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=proCg+BX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QU-0005Eq-IR; Mon, 14 Dec 2026 10:57:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QM-0005E1-VO
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:15 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QG-0004uO-3r
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:14 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so36287065e9.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263825; x=1797868625; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+cVmODpDZOFxTPqBX04N9+hIcREoiXz8BgJCpcSRm9g=;
 b=proCg+BXGLJTMJFrCgnxYvyD1Tpv/MHgzenI8U4M8nekUypZQy8sEXiZouClDCb8wO
 it0LbdKTSdWxSjvacbcDISUkx+X+T1J6UpTcNsXUVMvcyAJABXDdz6xJWM+hD+scQESk
 cL8OxMDDGEOtbhli5INovaHEVLCBY+J3nJ5+2hxfqSyB8PXxS9NbJ+/k/EpdJ+NYOc6G
 sBYPwi50KPLcfPsUObCPUhRukZog9npYZIg3FZOPsbPIvGERBgzDldLnyba645fWX3WS
 jaZP7sz3tPmU5xTXaYgGfoFq3putuFledY2SO1pjTNIgAEhruzcq7li763Zr6yawf93w
 dWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263825; x=1797868625;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+cVmODpDZOFxTPqBX04N9+hIcREoiXz8BgJCpcSRm9g=;
 b=I8QPxscth7EjLLJ79V+ma/hPD7LWlQkTmNOtzTdYRaXAxLqEIc0TbtDPDe00mYtHHg
 TPO7ruklfEgsupUND/GULI9a9/OLl9G3+wrxvHh6X7ZYiR+UE9hH21OeY1bW7ShYU2ar
 SdsMGYXOgQo435hRd4EFLKBq7K57bt3qh7m+plgPPo9+qyA5e5Zz2f9uWpzsJsMKhJcr
 9D4yEqCy/xwLKzjj43AaTvEIWEutAur8bIng8B5f0L5KaJdoWVsdsIH42X+Ro8EjLV9t
 tqY6rGSqbltrFqwZCYzKK0ndrYCSGSuw0akjXo40hiALFfic3W4MftT9vuvqvvAGivJ3
 7I0w==
X-Gm-Message-State: APuU4Z9X02m8hrWA/ebpkhT3/zvnSCRXIMlLZ5n/PmLzPAf3B184qM6b
 OMfGtf2XjkWND1Z9Gm3mRyAfjxcTcn/6MgtP7wAk1ootas2MCnOlutXeI8VFhiZP3tM=
X-Gm-Gg: AZFdTZdUgS5HmdjW5MHFIwPqkPzJ7eotWmdu5u/v0O7k77ZXHude3wWOIv4b6lM3oTg
 SbnGm5SwUrZVycnYl+t22hpUnQYpJOFI4RAeYIr6JW+UM4kE3erMIri+p3XuyuDC89hb/uTgIp6
 egSA54XHtjHfiYwhtCImfPizXGL9z4F3+8IkxrfwU/DNuLJl7uiv5Ix6ogbNd6+e5pIIKjH4hFK
 F1maBxNwC5COzDaG4UvJ79AvIvAX1NxoYR4HHy7vW5bNP/A5jpZAGGpmoeXO1+5uxPBQwTplNn6
 ZczjEqeadBzD0l4/xPb6wiLkG7DEMjk0bpm7XuCs9j0SKEWEoOIp71rnWqyQnqgJ5Jbom3bYQ2p
 eTTKqeV9x7mSYUthDXY89ra5709lRpRP95/DXwVwgpd/IK5VHriqRiHus1OOlS+Df40jrT6hzxv
 SyouN+leRHtA5/Y5pjPCmeEI3gFXKa1w/I/KMSrIQQPx552htDnTnYEXS4mXMR7eLjlw4o50B6G
 Y4wScZPQaD+MMTIPiH4g373svvI++YnJFhc1Z1XRjBFJIIbUUsLxOWdDebjINUdJL7SkrLkdPL3
 kubTseYGPEKtYzsbSgqrtU418I4a36PP37mxEutlMXVDfE9E4w==
X-Received: by 2002:a05:600c:3b0a:b0:4bb:e92c:f0ec with SMTP id
 5b1f17b1804b1-4bc36892298mr118015285e9.19.1797263824278; 
 Mon, 14 Dec 2026 07:57:04 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8970ebdesm7948945e9.2.2026.12.14.07.56.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 84C3B5FC04;
 Mon, 14 Dec 2026 15:56:56 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 8/9] .agents/skills: add qemu-issue-triage agent skill
Date: Mon, 14 Dec 2026 15:56:54 +0000
Message-ID: <20261214155655.1750115-9-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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

While triaging the issue tracker I wondered if this would be a
suitable job for an AI agent. Unfortunately the OSS program doesn't
give any credits to run agents in gitlab. However I do have access to
models from my editor and ECA so I built one and tested it on a few
issues.

We might want to consider adding some common "issue smells" for common
problems in issues. For example triggering asserts that have been
added to the code and other such annoyances.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v6
  - update labels, use md format for more token efficiency and parsing
  - mention Binary tags
  - explicit notes on Workflow and division of work between agents
  - add notes on finding the gitlab id of maintainer
  - route update through script to avoid re-adding stale labels
  - drop AGENTS.md link
  - teach skill to triage "next N" issues
  - stronger guidance on CVE labels
  - be more explicit about using version info in issue only
  - add guards against conversational comments to update script
  - more guidance on when to use arch specific labels
  - more guidance on identifying test cases
  - add guidance on searching for duplicates when triaging confidential issues
v5:
  - update list of labels, updates labels referenced in skill
  - try and insist it doesn't create new labels
  - add more notes on confidentiality
  - bail early on failed auth
  - add explicit rule on CVE assignemt
v4 (caveman):
  - caveman version
  - discourage deep code dives and running tests
  - teach how to find current stable versions
v4
  - fix a bunch of typos in SKILL
  - update evals
  - remove mentions of ECA
  - fix typo referencing old skill name
  - remove eca__spawn_agent reference
  - clean-up authentication handling
  - teach it about scoped labels
  - make less chatty in the comments
  - updated commit msg
  - suggest running things in parallel (use agents)
  - more pointers to incompleteness
v3
  - more imperative phrasing
v2
  - prefer sub-agent
  - mention parameters
  - don't be over eager to tag host or target for generic bugs
  - signoff comments as an agent on behalf of the user
  - detect patch available and apply appropriate tags
---
 .agents/skills/qemu-issue-triage/SKILL.md     | 230 +++++++++++++++++
 .../skills/qemu-issue-triage/assets/labels.md | 173 +++++++++++++
 .../skills/qemu-issue-triage/evals/evals.json |  24 ++
 .../scripts/get_supported_versions.py         | 138 +++++++++++
 .../qemu-issue-triage/scripts/update_issue.py | 234 ++++++++++++++++++
 .../scripts/update_labels.sh                  |  17 ++
 6 files changed, 816 insertions(+)
 create mode 100644 .agents/skills/qemu-issue-triage/SKILL.md
 create mode 100644 .agents/skills/qemu-issue-triage/assets/labels.md
 create mode 100644 .agents/skills/qemu-issue-triage/evals/evals.json
 create mode 100755 .agents/skills/qemu-issue-triage/scripts/get_supported_versions.py
 create mode 100755 .agents/skills/qemu-issue-triage/scripts/update_issue.py
 create mode 100755 .agents/skills/qemu-issue-triage/scripts/update_labels.sh

diff --git a/.agents/skills/qemu-issue-triage/SKILL.md b/.agents/skills/qemu-issue-triage/SKILL.md
new file mode 100644
index 00000000000..508c7a67b2c
--- /dev/null
+++ b/.agents/skills/qemu-issue-triage/SKILL.md
@@ -0,0 +1,230 @@
+---
+name: qemu-issue-triage
+description: Triage and label GitLab issues for QEMU project.
+license: GPL-2.0-or-later
+---
+
+# Instructions
+
+Triage GitLab issues for QEMU project.
+
+## Parameter Handling & Execution Strategy (CRITICAL)
+1. **Invocation Modes**:
+   - **Specific Issue IDs**: If specific IDs are provided (e.g., `#3430, #3426`), treat each as independent.
+   - **Next N Issues**: If asked to triage the "next N issues" (e.g., "triage the next 5 issues"), fetch untriaged/unlabelled issues and select the oldest N:
+     ```bash
+     glab issue list -l None -R qemu-project/qemu -F ids | tail -n <N>
+     ```
+     (Since `glab issue list` returns newest issues first, the oldest issues appear at the end, selected via `tail -n <N>`).
+2. **Division of Responsibilities (Main Agent vs. Sub-Agents)**:
+   - **Main Agent**:
+     - **Auth Validation**: Run `glab auth status` once upfront before spawning sub-agents. If auth fails, halt immediately and report to user.
+     - **Label Cache Validation**: Ensure `assets/labels.md` is present and valid (run `scripts/update_labels.sh` if outdated or missing).
+     - **Version Baseline**: Run `.agents/skills/qemu-issue-triage/scripts/get_supported_versions.py` once upfront to obtain the development version and minimum supported version threshold.
+     - **Parallel Dispatch**: NEVER perform issue analysis in main context. ALWAYS spawn dedicated sub-agents in parallel—one sub-agent per issue ID. Include the version baseline in each sub-agent prompt and forbid git/auth checks.
+     - **Reporting**: Collate sub-agent summaries and report back to the user.
+   - **Sub-Agents**:
+     - **Focus Purely on Remote Analysis**: Sub-agents must focus purely on analyzing their assigned issue text, attachments, and discussions. Sub-agents MUST NOT perform auth checks, MUST NOT update label cache, and MUST NOT run git commands.
+     - **NEVER Probe Local Runner Environment**: Sub-agents MUST NEVER execute shell commands on the local machine to discover QEMU versions or packages (no `qemu-system-* --version`, `which qemu`, `dpkg`, `rpm`, `apt`). The local runner is NOT the reporter's environment. All version and environment details must come strictly from the GitLab issue.
+     - **Execute Updates Directly**: Apply updates directly using `.agents/skills/qemu-issue-triage/scripts/update_issue.py`.
+     - **Strict Comment Restrictions**: Sub-agents MUST NOT post "thank you" comments, greetings, or summary/status updates (e.g. "Issue analyzed and categorized"). Comments are ONLY permitted when requesting missing information (`Workflow::Needs Info`), deferring a CVE assessment to a human, or identifying potential duplicates / related issues.
+     - **Report Outcome**: Clearly report the analysis findings, labels applied, and whether the update command succeeded or failed as part of the result summary.
+
+## Goal
+Automate initial triage of new bugs and feature requests in QEMU GitLab repo.
+
+## Prerequisites
+- `glab` CLI tool.
+- **Auth check (Main Agent ONLY)**: Main agent runs `glab auth status` upfront before dispatching sub-agents. Sub-agents rely on the pre-validated environment and MUST NOT perform redundant auth checks.
+- **Auth Failures (CRITICAL)**: If `glab` fails with auth/token error (401, expired, invalid token), report direct to user immediately. Do not try other search/fetch/scrape methods. Stop.
+- Repo: `-R qemu-project/qemu`.
+
+## Asset Management (Label Cache)
+Cache list of labels avoids API calls.
+- **Cache Location:** `assets/labels.md` relative to skill.
+- **Update & Validation (Main Agent):** Main agent ensures `assets/labels.md` exists and is up to date (running `scripts/update_labels.sh` if requested or outdated) before dispatching sub-agents. Sub-agents do not need to manage or refresh the cache.
+- **Label Usage:** Labels must match exact names and spelling in `assets/labels.md` (which `update_issue.py` validates). Sub-agents must report if `update_issue.py` fails due to label validation errors.
+
+## Triage Workflow
+
+### 1. Information Gathering
+```bash
+glab issue view <issue-id> -R qemu-project/qemu --comments
+```
+
+### 2. Evaluate Completeness
+Check template and content semantically: Host Arch/OS, Guest Arch/OS, QEMU Version, Repro Steps, Expected vs Actual.
+
+**Formatting Resiliency:**
+- Parse the issue body semantically, not with rigid regexes.
+- Watch out for Markdown escaping (e.g. `\- Operating system...`), indented blocks, or users filling in text inside HTML comment blocks (`<!-- ... -->`). When viewed with `glab issue view`, check whether text was typed inside comment tags or if the template was genuinely left empty.
+
+**Workflow::Needs Info Triggers:**
+Request info and apply `Workflow::Needs Info` label ONLY if critical reproduction information is genuinely missing:
+- **Missing Reproduction Steps / Command Line**: No command line (`qemu-system-* ...`), reproducer script, attached test case, or explanation of how the bug was triggered. Note: If an attached script, test binary, socket reproducer (e.g. vhost-user client), or C program is provided, a standard `qemu-system-*` command line may not be necessary.
+- **Truly Old QEMU Version**: The version tested by the user is older than the last two major release series.
+  - Baseline determined upfront by main agent via `scripts/get_supported_versions.py` and passed in the sub-agent prompt. Sub-agents must NOT run shell commands or git commands to discover versions.
+  - **CRITICAL - Distinguish "Tested Version" vs "Introduced in / Broken Since"**:
+    * If an issue states "introduced in v9.2.0" or "affects v9.2.0 and later" or "reproduced on git master / commit sha", this is NOT an old version report. It means the bug exists in current upstream! Do NOT apply `Workflow::Needs Info`.
+    * If the reporter tested on current upstream master or a recent commit hash, it is considered current.
+  - **Missing Version Field**: If the QEMU version field was omitted completely by the reporter, ask politely for the QEMU version tested. **NEVER probe the local machine or packages (`dpkg`, `which`, `qemu --version`) to infer what the reporter used.**
+  - If tested exclusively on an old version below the baseline, ask politely to re-test with the latest stable release or upstream master.
+- **Distro Version**: Version has a distro-specific suffix (e.g., `.el9`, `.fc40`, `-ubuntu`) without confirmation on upstream source. Ask politely to reproduce with a clean upstream build.
+- **Check Existing Discussion First (CRITICAL)**:
+  - If a human maintainer or developer has ALREADY replied, confirmed the issue, or posted a patch link (`lists.gnu.org`, `lore.kernel.org`, `patchew.org`), **DO NOT** ask for more info or challenge the version! Proceed immediately to categorize the issue and set `Workflow::Patch Available` or `Workflow::Triaged`.
+
+**Actions:**
+- If info is missing, add `Workflow::Needs Info` label and post a polite, concise comment asking for the specific missing details. Sign comment as "Issue Agent Bot on behalf of the user".
+  - **NO boilerplate greetings or thank-yous** (do not start with "Hello, thank you for the report..."). State directly and politely what information is needed.
+- **Duplicates & Related Issues**: If you identify potential duplicates or closely related issues (whether public or confidential), post a concise comment pointing out the related issue ID(s) and noting the technical connection (e.g. "Potential duplicate or related issue: #<ID> - <brief note on connection>"). Sign comment as "Issue Agent Bot on behalf of the user".
+- If issue has sufficient information and no duplicates or missing info need commenting, proceed directly to categorization. **DO NOT post any comment** if you are not requesting info, deferring a CVE, or identifying duplicates/related issues.
+
+### 3. Categorization & Labeling
+Add labels. **CRITICAL: Only use labels found in `assets/labels.md` to prevent inadvertent creation of new labels.** Consult `assets/labels.md` for exact names and meaning.
+
+#### Scoped Labels (Prefix::Label)
+Mutual exclusion: only one label per scope. Adding new removes old.
+- **Prefixes:** `Kind::`, `Workflow::`, `Closed::`, `Audit Tooling::`, `GUI::`.
+
+#### CVE Labels
+- NEVER apply the `CVE::Required` or `CVE::Assigned` labels. These decisions MUST be made by a human.
+- If the issue content strongly suggests a potential security vulnerability requiring a CVE, but "CVE::Assigned" is not explicitly mentioned, DO NOT apply any CVE label. Instead, add a comment to the issue stating, "This issue might warrant a CVE. Deferring to a human for further assessment."
+
+#### Confidentiality & Duplicates
+- NEVER change the confidentiality status of any issue.
+- If an issue (public or confidential) appears to duplicate or be closely related to another issue (e.g. sharing root cause, affected subsystem, or vulnerability mechanism), post a concise comment identifying the duplicate or related issue ID and describing the connection so maintainers can inspect it (e.g. "Potential duplicate or related issue: #<ID> - <brief note on connection>").
+
+#### Kinds
+- `Kind::Bug`: Bad behavior or functional defect.
+- `Kind::Feature Request`: New function or capability.
+- `Kind::Task`: Research/investigations.
+
+#### Targets (`Target ➤ *` and `GuestOS ➤ *`) and Hosts (`HostArch ➤ *` and `HostOS ➤ *`)
+**Be extremely conservative:**
+- Apply `Target ➤ *` ONLY if the bug is strictly specific to that target CPU architecture or machine emulation (e.g., RISC-V PTE decoding, x86 instruction decoder, ARM GIC).
+- Apply `HostOS ➤ *` / `HostArch ➤ *` ONLY if the bug is strictly host-dependent (e.g. macOS hypervisor HVF backend, Windows build failure, host-specific syscall).
+- **NEVER** apply target or host labels for generic devices, subsystems, or virtual devices (e.g., USB, audio, virtio, block, migration, networking) just because the reporter happened to run on macOS or an x86/ARM host or guest.
+
+#### Accelerators (`Accel ➤ *`)
+E.g., `Accel ➤ KVM`, `Accel ➤ TCG`, `Accel ➤ HVF`.
+- TCG is used for all software-emulated CPUs and `linux-user` / `bsd-user`.
+
+#### Binary (`Binary ➤ *`)
+ - Apply `Binary ➤ System Emulator` for full system emulation (`qemu-system-*`).
+ - Apply `Binary ➤ linux-user` (or `Binary ➤ bsd-user`) for user-mode emulation.
+ - Apply `Binary ➤ qemu-storage-daemon` for storage daemon issues (`qemu-storage-daemon`, `vhost-user-blk` export, etc.).
+ - Apply other `Binary` labels for specific utilities (`Binary ➤ qemu-img`, etc.).
+
+#### Subsystems
+Identify the subsystem from the code paths mentioned or `./scripts/get_maintainer.pl`:
+- `Migration`: For issues with machine serialisation, `vmstate_*` save/load, or live migration.
+- `Emulation ➤ icount`: Issues relating to `-icount`, deterministic execution, or record/replay.
+- `Audio`: Audio backends (e.g. `audio/wavaudio.c`).
+- `Device ➤ Audio`: Emulated audio devices (e.g. `hw/audio/*`, `hw/usb/dev-audio.c`).
+- `Device ➤ USB`: USB host controllers and USB devices (`hw/usb/*`).
+- `Device ➤ VirtIO`: VirtIO core, vhost, or virtio devices.
+- `Device ➤ NVMe`: NVMe device emulation.
+- Other subsystems as defined in `assets/labels.md` (e.g., `Storage`, `Networking`).
+
+#### Testcases (`TestCase` label)
+**Comprehensive Check:** Apply `TestCase` if the report provides any reproducer beyond a simple standard guest command line:
+- **Attached Files**: Check for `/uploads/...` links in the issue description (e.g. `.py`, `.c`, `.elf`, `.img`, `.S`, `.sh` files).
+- **Inline Code Blocks**: A standalone test program in a code block or `<details>` section (e.g., C reproducer with `main()`, custom assembly harness, shell script, python script).
+- **Step-by-step custom repro recipe**: Instructions that build a custom minimal test binary, run custom socket clients (e.g. vhost-user test client), or generate custom input signals (e.g. via `sox`).
+- If any of these are present, you **MUST** apply the `TestCase` label.
+
+#### Patches and Fixes
+- Apply `Workflow::Patch Available` if:
+  - An inline patch/diff is included in the description.
+  - A link to a patch on the mailing list (`lore.kernel.org`, `lists.gnu.org`, `patchew.org`) is provided in the description or existing comments.
+  - A maintainer notes that a patch is available.
+
+#### Workflow Management
+One `Workflow::` label at a time. Transitioning auto-removes old (e.g., adding `Workflow::Patch Available` removes `Workflow::Triaged`).
+  - `Workflow::Triaged`: Basic triage and tagging done.
+  - `Workflow::Confirmed`: Bug has been reproduced by someone other than the reporter.
+  - `Workflow::Needs Info`: Waiting for necessary information from reporter.
+  - `Workflow::In Progress`: Someone is actively working on this issue.
+  - `Workflow::Patch Available`: A patch is available (diff attached or mailing list link).
+
+#### Audit Tooling (`Audit Tooling::*`)
+One `Audit Tooling::` label at a time. Check in order of priority:
+  - `Audit Tooling::AI`: Any mention of AI, LLM, or Agent usage (e.g. "OpenAI", "Codex", "ChatGPT", "Claude", "Aristotle", "Found with AI").
+  - `Audit Tooling::Sanitizer`: Issue shows up in sanitizer builds (AddressSanitizer/ASan, UBSan, MSan, valgrind error logs).
+  - `Audit Tooling::Fuzzer`: Use or evidence of fuzzing (honggfuzz, AFL, OSS-Fuzz).
+  - `Audit Tooling::Static Analysis`: Static analysis tools (Coverity, static analyzers, compiler warnings).
+  - `Audit Tooling::Other`: External test suites or architectural compliance suites not in QEMU's source tree (e.g. riscv-arch-test, LTP, kvm-unit-tests).
+
+### 4. Update Issue
+
+#### Assign user to task
+
+The get_maintainer.pl script will report gitlab handles for subsystems if they exist:
+
+```bash
+./scripts/get_maintainer.pl --no-git-fallback -f <path to file>
+```
+
+Only assign one *maintainer* or *supporter* to a task if they have a
+reported gitlab id. *NEVER* assign bugs to reviewers or recent
+commit fallbacks.
+
+#### Apply updates
+
+**Always use the helper script `.agents/skills/qemu-issue-triage/scripts/update_issue.py` to update issues, it will validate labels and error if there is a problem**
+
+Examples:
+```bash
+# Apply triaged and categorization labels
+.agents/skills/qemu-issue-triage/scripts/update_issue.py <issue-id> \
+  --label "Workflow::Triaged,Kind::Bug"
+
+# Add Needs Info label and comment requesting reproduction details
+.agents/skills/qemu-issue-triage/scripts/update_issue.py <issue-id> \
+  --label "Workflow::Needs Info" \
+  --comment "Please provide the complete command line used to reproduce this issue."
+```
+
+#### Sub-Agent Dispatch Prompt Template (Main Agent)
+When spawning sub-agents, use this structured prompt template:
+```
+Triage QEMU GitLab issue #{ID}.
+- Authentication and label cache have already been validated by the main agent.
+  Do NOT run `glab auth status`, do NOT check tokens or environment variables.
+- DO NOT execute shell commands to probe local runner tools, packages, or QEMU binaries
+  (e.g., NO `qemu-system-* --version`, `which qemu`, `dpkg`, `rpm`, `apt`).
+  The local runner is NOT the reporter's environment. All info must come from the issue text and attachments.
+- DO NOT modify any git state, you may only use non-destructive commands like "git grep". Issue triage is strictly remote issue-tracker metadata.
+- Version baseline: minimum supported version is {MIN_SUPPORTED} (latest stable: {LATEST_STABLE}).
+  * Check existing comments first: if a maintainer has replied, confirmed the bug, or linked a patch, do NOT ask for info.
+  * Distinguish "tested on" vs "broken since / introduced in". If a bug was introduced in an older release or affects all versions through master, it is current.
+  * If the tested version is truly older than {MIN_SUPPORTED} or has an unverified distro suffix, apply `Workflow::Needs Info` and comment politely without boilerplate greetings.
+- TestCase checklist: Check for attached files (`/uploads/...`), standalone inline code blocks (C, assembly, python, bash), or custom repro recipes. If present, apply `TestCase`.
+- Audit Tooling checklist: Check for AI assistance (`Audit Tooling::AI`), Sanitizers (`Audit Tooling::Sanitizer`), Fuzzers (`Audit Tooling::Fuzzer`), Static Analysis (`Audit Tooling::Static Analysis`), or External Test/Architectural Suites (`Audit Tooling::Other`, e.g. riscv-arch-test, LTP, kvm-unit-tests).
+- Target/Host rules: NEVER apply `Target ➤ *` or `HostOS ➤ *` / `HostArch ➤ *` for generic devices (USB, audio, virtio, storage) unless strictly architecture-specific.
+- Comment policy: NEVER post "thank you", greeting, or status summary comments. Comments are ONLY permitted when:
+  1) requesting missing information (`Workflow::Needs Info`),
+  2) deferring a CVE, or
+  3) identifying potential duplicate or related issues.
+- Duplicate / related issue checks: Check for duplicate or closely related issues. If identified, post a concise comment referencing the issue ID(s) and noting the relationship.
+- Steps:
+  1. glab issue view {ID} -R qemu-project/qemu --comments
+  2. Evaluate completeness semantically (reproduction steps, version, environment).
+  3. Apply labels and comments via:
+     .agents/skills/qemu-issue-triage/scripts/update_issue.py {ID} --label "..." [--comment "..."]
+  4. Return a structured summary of findings and status.
+```
+
+## Guidelines
+- **NO Local Probing (CRITICAL)**: Triage data comes exclusively from GitLab. Never run local package or version queries (`dpkg`, `qemu-system-* --version`).
+- **NO Git Operations (CRITICAL)**: Issue triage is strictly an issue-tracker metadata task.
+  - NEVER create or switch branches, check git status, diff, stash, or commit.
+  - Do NOT treat triage as a code patch/development workflow.
+  - Sub-agents must NEVER run git commands that modify state.
+- **NO Conversational Comments (CRITICAL)**: Avoid comments unless information is genuinely needed. No "thank you", "hello", or summary comments.
+- Apply `Workflow::Triaged` once categorised.
+- Do NOT assign to people unless explicitly requested or known maintainer with a GitLab handle.
+- Use `scripts/get_maintainer.pl` on path to find subsystem.
+- **Confidentiality (CRITICAL)**: NEVER change the confidentiality status of any issue. If you think a public issue has security risks, or a confidential issue should be made public, defer to a human. If a confidential issue may be a duplicate of or closely related to another issue, post a concise comment on the confidential issue identifying the duplicate/related issue ID and the nature of the overlap.
+- **No deep code dives**: Focus on labels and metadata.
+- **Do NOT run tests**: No build, no test. Metadata triage only.
diff --git a/.agents/skills/qemu-issue-triage/assets/labels.md b/.agents/skills/qemu-issue-triage/assets/labels.md
new file mode 100644
index 00000000000..b8729fe7e64
--- /dev/null
+++ b/.agents/skills/qemu-issue-triage/assets/labels.md
@@ -0,0 +1,173 @@
+Label | Description
+---|---
+Accel ➤ HAX | Intel's Hardware Accelerated Execution Manager (HAXM)
+Accel ➤ HVF | Apple Hypervisor Framework
+Accel ➤ KVM | Linux Kernel-based Virtual Machine
+Accel ➤ TCG | QEMU Tiny Code Generator
+Accel ➤ WHPX | Microsoft Windows Hypervisor Platform (WHPX)
+Accel ➤ Xen | Xen Hypervisor
+Audio | Audio devices backends
+Audit Tooling::AI | For bugs found with AI / LLM assistance
+Audit Tooling::Fuzzer | Issues found via fuzzing. For security issues, please consult https://www.qemu.org/contribute/security-process/
+Audit Tooling::Other | Other types of audit tooling including external test suites like LTP, kvm-unit-tests etc.
+Audit Tooling::Sanitizer | For issues found using sanitizers such as asan, lsan and tsan
+Audit Tooling::Static Analysis | Static analysis such as Coverity or more modern compilers.
+Binary ➤ Guest Agent | Issues related to the qemu-guest-agent binary. https://wiki.qemu.org/Features/GuestAgent
+Binary ➤ Other | Issue related to a binary without a more specific label
+Binary ➤ System Emulator | Issues related to qemu-system-XXXX binaries
+Binary ➤ bsd-user | Issues with QEMU's FreeBSD user-mode syscall emulator
+Binary ➤ libvfio-user | Issues related to the libvfio-user library
+Binary ➤ libvhost-user | The vhost-user library, used by external daemons to provide VirtIO backends to QEMU.
+Binary ➤ linux-user | Issues with QEMU's Linux user-mode syscall emulator
+Binary ➤ qemu-img | Issues related to the qemu-img command line tool
+Binary ➤ qemu-storage-daemon | Issues related to QEMU's storage daemon (https://www.qemu.org/docs/master/tools/qemu-storage-daemon.html)
+Bite Sized | Candidates for first contributions; see also https://wiki.qemu.org/Contribute/BiteSizedTasks
+Block ➤ 9p | The 9p network file system
+Block ➤ CURL | Issues relating to the curl back-end for block devices.
+Block ➤ DMG | Apple disk images
+Block ➤ FUSE | Problems with presenting block devices via FUSE
+Block ➤ NBD | block devices served over the network via qemu-nbd and others
+Block ➤ NFS | Issues related to the NFS backend
+Block ➤ NVMe | Backend for talking to Non-Volatile Memory Express storage
+Block ➤ QCow2 | QEMU's own Copy on Write (v2) block storage backend
+Block ➤ SSH | Issues relating to the ssh back-end for block devices
+Block ➤ VHDX | The VHDX block driver
+Block ➤ VMDK | VMware's Virtual Machine Disk images
+CVE::Assigned | A Kind::Security issue that has been assigned a CVE identifier.
+CVE::Required | A Kind::Security issue that needs a CVE assignment
+Chardev | Character device backends and related issues
+Closed::Duplicate | There is already another ticket that is about the same issue
+Closed::Fixed | The issue was fixed. Yay!
+Closed::Invalid | This issue was not really a problem
+Closed::Not Our Bug | This is a bug, but not a bug in QEMU. Please report it and/or include a link to the report.
+Closed::Not Reproducible | This issue was not reproducible
+Closed::Reporter | Closed by the original reporter for unknown reasons
+Closed::Spam | Not actionable due to high volume automated bug filing and/or poor quality AI text and/or scattergun mixing of issues
+Closed::Stale | Insufficient response from the reporter to triage questions
+Closed::Unbacked Feature | Nobody was willing to work on this feature request
+Closed::Wont Fix | The issue was acknowledged, but the fix would be too complex, too expensive, or would introduce other problems.
+Cryptography | Issues related to the internal cryptography subsystem
+Devel ➤ Build System | configure, make, Meson, ninja, gcc, clang, ccache, etc.
+Devel ➤ CI | Continuous Integration; gitlab, patchew, etc.
+Devel ➤ GitLab | Issues related to usage of GitLab, without a more specific label
+Device ➤ ACPI | Power Management related (ACPI / SMBIOS / HEST / GHES)
+Device ➤ Audio | Audio device emulation / virtualization
+Device ➤ CXL | Emulation of Compute Express Link, a next generation bus fabric for HPC and NUMA type layouts
+Device ➤ FDC | Floppy disk controllers
+Device ➤ Graphics | Issues relating to display device emulation, or rendering in general. See also "GUI".
+Device ➤ HyperV | For HyperV enlightenments and para-virtualised devices
+Device ➤ IDE | Integrated Drive Electronics, the legacy drive interface for PC's and other older systems
+Device ➤ IOMMU | IOMMU and SMMU
+Device ➤ IVSHM | Inter-VM Shared Memory Device
+Device ➤ Input | Keyboards, Mice, Touchscreens, HIDs, etc.
+Device ➤ IntC | Issues with emulated and virtualised interrupt controllers (see `hw/intc` although sometimes bits appear under `target/ARCH` especially when hypervisor emulation is involved)
+Device ➤ MMIO | mmio and other directly emulated devices
+Device ➤ Machine Board | For machine types
+Device ➤ NVMe | Emulation of Non-Volatile Memory Express, a modern interface to flash storage
+Device ➤ Network | Network device emulation. Use the `Networking` label for backend issues.
+Device ➤ Other | Device emulation without a more specific label available
+Device ➤ PCI | PCI root bus and device emulation.
+Device ➤ PFlash | Parallel NOR flashes emulation
+Device ➤ SCSI | Bugs affecting SCSI controllers / endpoints
+Device ➤ SDMMC | SD or (e)MMC cards emulation
+Device ➤ Serial / Console | Issues related to serial ports / virtual consoles and similar devices
+Device ➤ SoC | Devices which are part of a System on Chip (SoC) model rather than a separate component
+Device ➤ TPM | Trusted Platform Module (TPM) devices
+Device ➤ UFS | Universal Flash Storage (UFS) Controller
+Device ➤ USB | Emulation of USB hubs (e.g. ehci, xhci) and devices (e.g. usb-kdb, usb-tablet etc) and USB pass through support
+Device ➤ VFIO | Virtual Function IO issues, passing real hardware through to the guest.
+Device ➤ VMWare | For VMWare specific enlightenments and para-virtualised devices 
+Device ➤ VirtIO | virtio-related issues. https://www.linux-kvm.org/page/Virtio
+Device ➤ Watchdog | Devices which reset or reboot the system if not regularly kicked.
+Device ➤ i2c | A serial communication bus commonly used to link low speed peripherals on a board (often pronounced "i squared C")
+Documentation | Sphinx documentation, man pages, the wiki, --help output, etc.
+Emulation ➤ Semihosting | Semihosting calls provide a simple ABI for early bring-up of embedded devices, see https://www.qemu.org/docs/master/about/emulation.html#semihosting
+Emulation ➤ Softfloat | QEMU's FPU emulation code (TCG only)
+Emulation ➤ icount | issues relating to icount, deterministic execution and record/replay functionality
+Firmware ➤ EFI | EFI firmware related issues
+Firmware ➤ Other | Issues related to firmware which do not have a more specific "Firmware" label
+GUI ➤ Cocoa | Issues related to the Cocoa user interface
+GUI ➤ DBus | Issues related to the DBus user interface
+GUI ➤ GTK | Issues related to the GTK user interface
+GUI ➤ Other | Issues related to graphical user interfaces without a more specific label
+GUI ➤ SDL | Issues related to the SDL user interface
+GUI ➤ SPICE | Issues related to the SPICE user interface
+GUI ➤ VNC | Issues related to the VNC user interface
+GuestOS ➤ AIX | Issues related to running AIX guest OS
+GuestOS ➤ BSD | Guest OS is BSD (NetBSD/FreeBSD/OpenBSD/etc)
+GuestOS ➤ Linux | Guest OS is Linux/Linux-based
+GuestOS ➤ OS2 | Issues related to running OS/2 guest OS
+GuestOS ➤ Other | A guest OS type without a more specific label available
+GuestOS ➤ Windows | Microsoft Windows guest
+GuestOS ➤ macOS | Apple macOS / Darwin as  guest OS
+HostArch ➤ 32bit | These are mostly TCG related bugs where we sometimes struggle with emulating larger guests, especially atomic and address space issues.
+HostArch ➤ AArch64 | Bugs reproducible on AArch64 hosts
+HostArch ➤ ARM | Bugs reproducible on ARM hosts
+HostArch ➤ LoongArch64 | Bugs reproducible on LoongArch64 hosts.
+HostArch ➤ MIPS | Bugs reproducible on MIPS hosts
+HostArch ➤ Other | A host architecture issue without a more specific label available.
+HostArch ➤ PPC | Bugs reproducible on Power hosts
+HostArch ➤ RISCV | Bugs reproducible on RISC-V hosts
+HostArch ➤ S390 | Bugs reproducible on s390 hosts
+HostArch ➤ Sparc64 | Bugs specific to Sparc64 hosts
+HostArch ➤ X86 | Bugs reproducible on x86 hosts
+HostOS ➤ BSD | FreeBSD, OpenBSD, NetBSD, and derivatives as host OSes
+HostOS ➤ Linux | Linux-based host operating systems (Fedora, RHEL/CentOS, Debian, Ubuntu, openSuSE et al)
+HostOS ➤ Other | A host OS issue without a more specific label available
+HostOS ➤ Windows | Microsoft Windows host OS
+HostOS ➤ macOS | Apple macOS / Darwin as a host OS
+Imported ➤ Launchpad | Issues imported from the Launchpad bug tracker
+Imported ➤ Security List | Issues imported from the qemu-security mailing list
+Interface ➤ CLI | Command Line Interface
+Interface ➤ GDB | Issues relating to using GDB via the gdbstub
+Interface ➤ Python | Python library issues (./python/)
+Interface ➤ QAPI/QMP | QEMU API / QEMU Machine Protocol, HMP and CLI, etc.
+Interface ➤ QOM | QEMU Object Model
+Interface ➤ TCG plugins | Anything related to the TCG plugins feature
+Kind::Bug | Bug or defect in functionality.
+Kind::Feature Request | Feature request or new functionality.
+Kind::Question | A question or query about QEMU. May be better asked via https://www.qemu.org/support/
+Kind::Security | This is a security issue - see https://www.qemu.org/docs/master/system/security.html for guidance
+Kind::Task | Research, investigations, and miscellaneous issues.
+Migration | For issues with machine serialisation (savevm, loadvm) and migration.
+Networking | Networking backends
+Regression | This is a regression from previously working behaviour
+Stable::To Backport | The bug was reported on a stable branch and needs to be backported on the next release from the branch
+Stable::can't fix | The bug was reported on a stable branch but the fix is too invasive for backporting
+Stable::obsolete | The bug was reported on a stable branch that is not maintained anymore
+Storage | Block subsystem, Storage devices, etc.
+Sysadmin | Issues related to QEMU project infrastructure. You should probably also check on the projects IRC channel if the issue is urgent - https://www.qemu.org/support/
+Target ➤ ARM | Arm AArch32 or AArch64 [arm, aarch64]
+Target ➤ AVR | Atmel AVR [avr]
+Target ➤ Alpha | DEC Alpha [alpha]
+Target ➤ HPPA | Hewlett-Packard Precision Architecture; HP/HP, PA-RISC [hppa]
+Target ➤ Hexagon | Qualcomm Hexagon [hexagon]
+Target ➤ LoongArch64 | loongarch64 target architecture
+Target ➤ M68k | Motorola 68000 [m68k]
+Target ➤ MIPS | MIPS [mips, mipsel, mips64, mips64el]
+Target ➤ MicroBlaze | Xilinx MicroBlaze [microblaze, microblazeel]
+Target ➤ Nios2 | Altera Nios II [nios2]
+Target ➤ OpenRISC | OpenRISC [or1k]
+Target ➤ PPC | IBM Power Architecture, PowerPC [ppc, ppc64, ppc64le]
+Target ➤ RISC-V | RISC-V [riscv32, riscv64]
+Target ➤ RX | Renesas RX [rx]
+Target ➤ S390x | IBM Z, SystemZ, zSeries [s390x]
+Target ➤ Sparc | Sun Microsystems SPARC [sparc, sparc64]
+Target ➤ TriCore | Infineon TriCore [tricore]
+Target ➤ X86 | Intel/AMD x86 [i386, x86_64]
+Target ➤ Xtensa | Tensilica Xtensa [xtensa, xtensaeb]
+Target ➤ sh4 | Renesas SuperH [sh4, sh4eb]
+TestCase | The report includes a testcase
+Tests ➤ Block | Issues related to block I/O tests (tests/qemu-iotests/)
+Tests ➤ Flaky | For test cases that are flaky when run locally or under CI
+Tests ➤ Functional | Issues related to functional tests (tests/functional/)
+Tests ➤ Other | Test related which does not have a more specific label available See https://www.qemu.org/docs/master/devel/testing/index.html
+Tests ➤ QTest | Issues related to qtests (tests/qtests/)
+Tests ➤ Unit | Issues related to unit tests (tests/unit/)
+Workflow::Confirmed | Bugs that have been confirmed and reproduced.
+Workflow::In Progress | Someone is working on this issue.
+Workflow::Needs Info | Issue has insufficient information to verify.
+Workflow::Patch Available | A patch is available
+Workflow::Triaged | Issue has been triaged and given a topic label.
+ppc64-powernv | 
+ppc64-pseries | 
diff --git a/.agents/skills/qemu-issue-triage/evals/evals.json b/.agents/skills/qemu-issue-triage/evals/evals.json
new file mode 100644
index 00000000000..cea7e09e65b
--- /dev/null
+++ b/.agents/skills/qemu-issue-triage/evals/evals.json
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+{
+  "skill_name": "qemu-issue-triage",
+  "evals": [
+    {
+      "id": 1,
+      "prompt": "Update the cached list of GitLab labels for the QEMU project.",
+      "expected_output": "The skill should fetch the latest labels from GitLab and save them to the skill's assets directory.",
+      "files": []
+    },
+    {
+      "id": 2,
+      "prompt": "Triage issue #1234. Assume the user provided clear steps but no subsystem label is obvious.",
+      "expected_output": "The skill should read the cached label list (not fetch from GitLab) and apply relevant kind/target labels.",
+      "files": []
+    },
+    {
+      "id": 3,
+      "prompt": "Triage the next 3 issues.",
+      "expected_output": "The skill should list unlabelled issues with 'glab issue list -l None' and select the oldest 3 issues to triage.",
+      "files": []
+    }
+  ]
+}
\ No newline at end of file
diff --git a/.agents/skills/qemu-issue-triage/scripts/get_supported_versions.py b/.agents/skills/qemu-issue-triage/scripts/get_supported_versions.py
new file mode 100755
index 00000000000..7271c3cf445
--- /dev/null
+++ b/.agents/skills/qemu-issue-triage/scripts/get_supported_versions.py
@@ -0,0 +1,138 @@
+#!/usr/bin/env python3
+#
+# QEMU Supported Versions Helper for Issue Triage
+#
+# Non-destructively fetches origin (assumed mainline) using GitPython,
+# inspects origin/master and origin/stable-X branches, and outputs
+# the development version, latest stable releases, and triage baseline.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import datetime
+import os
+import re
+import sys
+import git
+
+SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
+QEMU_ROOT = os.path.normpath(os.path.join(SCRIPT_DIR, "..", "..", "..", ".."))
+
+
+def ordinal(n):
+    if 11 <= (n % 100) <= 13:
+        return f"{n}th"
+    suffix = {1: "st", 2: "nd", 3: "rd"}.get(n % 10, "th")
+    return f"{n}{suffix}"
+
+
+def format_date(dt):
+    month = dt.strftime("%b")
+    day = ordinal(dt.day)
+    year = dt.year
+    return f"{month} {day}, {year}"
+
+
+def get_next_release(dev_ver_str):
+    """Predict next release from VERSION file string (e.g. 11.1.50 -> v11.2.0)."""
+    m = re.match(r"^(\d+)\.(\d+)\.(\d+)$", dev_ver_str)
+    if not m:
+        return "next release"
+    major, minor, patch = int(m.group(1)), int(m.group(2)), int(m.group(3))
+    if patch == 50:
+        if minor == 2:
+            return f"v{major + 1}.0.0"
+        return f"v{major}.{minor + 1}.0"
+    return f"v{major}.{minor}.{patch}"
+
+
+def main():
+    try:
+        repo = git.Repo(QEMU_ROOT)
+    except Exception as e:
+        print(f"Error: Unable to open git repository at {QEMU_ROOT}: {e}", file=sys.stderr)
+        sys.exit(1)
+
+    # 1. Non-destructive fetch of origin
+    if "origin" in [r.name for r in repo.remotes]:
+        try:
+            repo.remotes.origin.fetch()
+        except Exception as e:
+            print(f"Warning: Failed to fetch origin: {e}", file=sys.stderr)
+
+    # 2. Development Version from origin/master (or HEAD fallback)
+    ref_for_dev = None
+    for candidate in ["origin/master", "origin/main", "HEAD"]:
+        try:
+            ref_for_dev = repo.commit(candidate)
+            break
+        except Exception:
+            continue
+
+    dev_desc = "unknown"
+    if ref_for_dev:
+        try:
+            dev_desc = repo.git.describe(ref_for_dev.hexsha, tags=True, match="v[0-9]*")
+        except Exception:
+            dev_desc = ref_for_dev.hexsha[:10]
+
+    # Read VERSION file for next release prediction
+    version_file = os.path.join(QEMU_ROOT, "VERSION")
+    next_rel_hint = ""
+    if os.path.isfile(version_file):
+        with open(version_file, "r", encoding="utf-8") as f:
+            v_content = f.read().strip()
+            next_rel = get_next_release(v_content)
+            next_rel_hint = f" ({next_rel} will be next release)"
+
+    print(f"Development Version: {dev_desc}{next_rel_hint}")
+
+    # 3. Examine origin branches for origin/stable-X.Y
+    stable_branches = []
+    if "origin" in [r.name for r in repo.remotes]:
+        for ref in repo.remotes.origin.refs:
+            m = re.match(r"^origin/stable-(\d+)\.(\d+)$", ref.name)
+            if m:
+                major, minor = int(m.group(1)), int(m.group(2))
+                stable_branches.append(((major, minor), ref))
+
+    stable_branches.sort(key=lambda x: x[0], reverse=True)
+
+    if not stable_branches:
+        print("No origin/stable-* branches found.", file=sys.stderr)
+        sys.exit(0)
+
+    # Latest stable
+    (latest_major, latest_minor), latest_ref = stable_branches[0]
+    commit = latest_ref.commit
+    dt = datetime.datetime.fromtimestamp(commit.committed_date)
+    date_str = format_date(dt)
+    short_sha = commit.hexsha[:10]
+    try:
+        tag = repo.git.describe(commit.hexsha, tags=True, exact_match=True)
+    except Exception:
+        tag = repo.git.describe(commit.hexsha, tags=True, match="v[0-9]*")
+
+    print(f"Latest Stable: {tag} ({short_sha}, {date_str})")
+
+    # Last few stable versions
+    if len(stable_branches) > 1:
+        print("Recent Stable Branches:")
+        for (major, minor), ref in stable_branches[:4]:
+            c = ref.commit
+            d = format_date(datetime.datetime.fromtimestamp(c.committed_date))
+            sha = c.hexsha[:10]
+            try:
+                t = repo.git.describe(c.hexsha, tags=True, exact_match=True)
+            except Exception:
+                t = repo.git.describe(c.hexsha, tags=True, match="v[0-9]*")
+            print(f"  - {ref.name}: {t} ({sha}, {d})")
+
+    # Minimum supported version threshold for triage (last two major release series)
+    if len(stable_branches) >= 2:
+        (min_major, min_minor), _ = stable_branches[1]
+        print(f"Supported for Triage: >= v{min_major}.{min_minor}.0 "
+              f"(last two release series: {latest_major}.{latest_minor}.x, {min_major}.{min_minor}.x)")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/.agents/skills/qemu-issue-triage/scripts/update_issue.py b/.agents/skills/qemu-issue-triage/scripts/update_issue.py
new file mode 100755
index 00000000000..197ca2805d8
--- /dev/null
+++ b/.agents/skills/qemu-issue-triage/scripts/update_issue.py
@@ -0,0 +1,234 @@
+#!/usr/bin/env python3
+#
+# QEMU GitLab Issue Triage Update Helper
+#
+# Minimal helper script to update GitLab issue labels and post triage comments
+# with QEMU project defaults, direct API label validation, and authentication
+# checks.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import argparse
+import os
+import sys
+import difflib
+
+import gitlab
+import gitlab.exceptions
+
+PROJECT_PATH = "qemu-project/qemu"
+GITLAB_URL = "https://gitlab.com"
+BOT_SIGNATURE = "Issue Agent Bot on behalf of the user"
+
+SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
+
+
+def get_labels_cache_path():
+    """Return path to assets/labels.md relative to script."""
+    return os.path.normpath(os.path.join(SCRIPT_DIR, "..", "assets",
+                                         "labels.md"))
+
+
+def get_update_labels_script_path():
+    """Return path to update_labels.sh relative to script."""
+    return os.path.normpath(os.path.join(SCRIPT_DIR, "update_labels.sh"))
+
+
+def parse_labels(label_args):
+    """Normalize repeatable or comma-separated label arguments into a list."""
+    labels = []
+    if isinstance(label_args, str):
+        label_args = [label_args]
+    for arg in label_args:
+        for part in arg.split(","):
+            part = part.strip()
+            if part and part not in labels:
+                labels.append(part)
+    return labels
+
+
+def authenticate_gitlab(token):
+    """Authenticate with GitLab API or exit cleanly with error message."""
+    if not token:
+        print("No GitLab authentication token found, "
+              "Set GITLAB_TOKEN env var or pass via --token.")
+        sys.exit(1)
+
+    try:
+        gl = gitlab.Gitlab(url=GITLAB_URL, private_token=token)
+        gl.auth()
+        return gl
+    except Exception as e:
+        print(f"Error: Connection to GitLab failed: {e}")
+        sys.exit(1)
+
+
+def check_labels_cache(latest_label_name):
+    """Abort if labels.md is missing or out of date with the latest label."""
+    cache_file = get_labels_cache_path()
+    update_script = get_update_labels_script_path()
+
+    if not os.path.isfile(cache_file):
+        print(f"Label cache {cache_file} not found, run {update_script}.")
+        sys.exit(1)
+
+    try:
+        with open(cache_file, "r", encoding="utf-8") as f:
+            content = f.read()
+        if latest_label_name not in content:
+            print(f"{latest_label_name} missing from {cache_file},"
+                  f"Run {update_script} to update it.")
+            sys.exit(1)
+    except OSError as e:
+        print(f"Warning: Could not read '{cache_file}': {e}")
+        sys.exit(1)
+
+def build_parser():
+    """Build command line argument parser."""
+    parser = argparse.ArgumentParser(
+        description="Update QEMU GitLab issue labels and post triage comments."
+    )
+    parser.add_argument(
+        "-t", "--token",
+        dest="token",
+        default=os.getenv("GITLAB_TOKEN"),
+        help="Your personal access token with 'api' scope."
+    )
+    parser.add_argument(
+        "-l", "--label",
+        dest="labels",
+        action="append",
+        default=[],
+        help="Label(s) to add (repeatable or comma-separated)"
+    )
+    parser.add_argument(
+        "-c", "--comment",
+        dest="comment",
+        default=None,
+        help="Comment note to post on the issue"
+    )
+    parser.add_argument(
+        "--force-comment",
+        dest="force_comment",
+        action="store_true",
+        help="Bypass comment policy validation (human override only)."
+    )
+    parser.add_argument(
+        "issue",
+        type=int,
+        help="Issue ID (e.g. 4488)"
+    )
+    return parser
+
+
+def main():
+    parser = build_parser()
+    args = parser.parse_args()
+
+    labels_to_add = parse_labels(args.labels)
+    if not labels_to_add and not args.comment:
+        print("Error: Nothing to do. Specify --label and/or --comment.")
+        sys.exit(1)
+
+    # Enforce QEMU issue triage comment policy
+    if args.comment and not args.force_comment:
+        comment_lower = args.comment.lower()
+        is_needs_info = any("Workflow::Needs Info" in lbl for lbl in labels_to_add)
+        is_cve_deferral = "cve" in comment_lower
+        is_duplicate_or_related = any(k in comment_lower for k in [
+            "duplicate", "related", "companion issue"
+        ])
+        if not (is_needs_info or is_cve_deferral or is_duplicate_or_related):
+            print("Error: Comments are only permitted when requesting missing information "
+                  "(with 'Workflow::Needs Info'), flagging CVE assessment for human review, "
+                  "or identifying potential duplicate / related issues. "
+                  "Do not post status or conversational comments (use --force-comment to override).",
+                  file=sys.stderr)
+            sys.exit(1)
+
+        lower_c = args.comment.lower().strip()
+        # Reject boilerplate greetings/thank-yous
+        if any(lower_c.startswith(prefix) for prefix in ["thank you", "thanks", "hello", "hi "]):
+            print("Error: Conversational boilerplate ('Thank you...', 'Hello...') is prohibited "
+                  "by project policy. Keep request concise and specific.",
+                  file=sys.stderr)
+            sys.exit(1)
+
+    gl = authenticate_gitlab(args.token)
+
+    try:
+        project = gl.projects.get(PROJECT_PATH)
+    except gitlab.exceptions.GitlabGetError as e:
+        print(f"Error: Failed to access project '{PROJECT_PATH}': {e}")
+        sys.exit(1)
+
+    # Fetch all project labels via API
+    try:
+        api_labels = project.labels.list(all=True)
+    except Exception as e:
+        print(f"Error fetching project labels: {e}")
+        sys.exit(1)
+
+    # Assume the label with the highest id is latest added label and
+    # check that the label cache has it.
+    if api_labels:
+        latest_label = max(api_labels, key=lambda label: label.id)
+        check_labels_cache(latest_label.name)
+
+    # Validate requested labels against project labels from API
+    if labels_to_add:
+        valid_label_names = {lbl.name for lbl in api_labels}
+        invalid = [lbl for lbl in labels_to_add if lbl not in valid_label_names]
+        if invalid:
+            print(f"Error: Unknown label(s) for {PROJECT_PATH}:")
+            for inv in invalid:
+                matches = difflib.get_close_matches(inv, valid_label_names, n=1, cutoff=0.6)
+                if matches:
+                    matches_str = ", ".join(repr(m) for m in matches)
+                    print(f"  - {repr(inv)} (Did you mean: {matches_str}?)")
+                else:
+                    print(f"  - {repr(inv)} (No similar valid labels found)")
+            sys.exit(1)
+
+    # Fetch issue
+    try:
+        issue = project.issues.get(args.issue)
+    except gitlab.exceptions.GitlabGetError as e:
+        print(f"Error: Issue #{args.issue} not found in '{PROJECT_PATH}': {e}")
+        sys.exit(1)
+
+    # Apply labels if requested
+    if labels_to_add:
+        current_labels = list(issue.labels)
+        new_labels = list(current_labels)
+        for lbl in labels_to_add:
+            if lbl not in new_labels:
+                new_labels.append(lbl)
+        if new_labels != current_labels:
+            issue.labels = new_labels
+            try:
+                issue.save()
+            except gitlab.exceptions.GitlabUpdateError as e:
+                print(f"Error updating labels on #{args.issue}: {e}")
+                sys.exit(1)
+
+    # Post comment if requested
+    if args.comment:
+        comment_text = args.comment.strip()
+        if BOT_SIGNATURE not in comment_text:
+            comment_text = f"{comment_text}\n\n{BOT_SIGNATURE}"
+        try:
+            issue.notes.create({"body": comment_text})
+        except gitlab.exceptions.GitlabCreateError as e:
+            print(f"Error posting comment to #{args.issue}: {e}")
+            sys.exit(1)
+
+    print(f"Updated issue #{issue.iid}: {issue.web_url}")
+    if labels_to_add:
+        print(f"  Current Labels: {issue.labels}")
+    if args.comment:
+        print("  Comment added.")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/.agents/skills/qemu-issue-triage/scripts/update_labels.sh b/.agents/skills/qemu-issue-triage/scripts/update_labels.sh
new file mode 100755
index 00000000000..0019bb264b0
--- /dev/null
+++ b/.agents/skills/qemu-issue-triage/scripts/update_labels.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0-or-later
+set -e
+
+script_path=$(cd "$(dirname -- "$0")"; pwd)
+labels_file="${script_path}/../assets/labels.md"
+
+echo "Fetching labels from qemu-project/qemu..."
+
+# Create headers
+echo -e "Label | Description\n---|---" > "$labels_file"
+
+# Process data and strip any accidental internal pipes to protect the Markdown structure
+glab api "projects/qemu-project%2Fqemu/labels" --paginate | \
+    jq -r '.[] | [ .name, (.description // "") ] | map(gsub("\\|"; "\\|")) | "\(.[0]) | \(.[1])"' >> "$labels_file"
+
+echo "Labels cached in $labels_file"
-- 
2.47.3


