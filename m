Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051AB606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T51Dokrs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QL-0005Dv-2D; Mon, 14 Dec 2026 10:57:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QE-0005Cp-3v
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:06 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QA-0004Z6-Im
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:04 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso2376579f8f.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263821; x=1797868621; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EH5OCAIk97jmRqKude3fghE/RW9LQB7YWMH/VjdoL68=;
 b=T51DokrsNKs0oZiNrzjRQshGU1bqv5MbF6hSQsqYJPoZmhSo30ba5vQShyQ4EFutUV
 ttln59r5oSnI45qU0nvHdsxgwN9HILcJJXaukwKFx/qr8v1X0AjabWHR766VpljxJGtV
 l574kG50GIlvdafIhNkFKAXdmYY4be7h5W2g+6E4DBemqrV0ML5Sal0yrh2T0sNb5J4O
 pHLAI0i7vgLB07xea5XmxgXvbvc+m6QibJ++UZNu/lDSCAcQzxAYpcsxtEzLjkqBGxTY
 34yBPaiUx9kNo59FZa0o/3XApV3HAXPnp0+Q+awoc3hKkOLyEMw6Mwf0dvzBHuWNd25N
 k8Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263821; x=1797868621;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EH5OCAIk97jmRqKude3fghE/RW9LQB7YWMH/VjdoL68=;
 b=ZxhGGFQtkEz9K6HAsoEfgE6J5bnTYq9I/dvVFzZD7lgH/UW1NLIeH7yWlqzL2Y0lX8
 lMJoKTd2QJ+/8dR0PWf9gU7gXJSxccH4kXbdD7DtI3t14EYamyazqDq+QsD8MYQ/EGFk
 CQx+xxYkdAD4jFSFDKv27y2cLtrPeIqLlzp9fgYfk7bxueSQwH/JU0zow32gbb+x75os
 5foJoRBD5rDRXGb6d/CArfB+FluclBb/CuKfnikVqJLXbKMeD/vT3gxrbBRACSLrt2iQ
 RPCDmg/TLoJ7/Q888h/OG7aRdUKAoJk0u9ehRlwJgalB2Woh1zCz3NBDz7Me9lp7b35p
 7vdg==
X-Gm-Message-State: AB4q+uFoowtV2QvBRL3Fp7+CTd5nhgmrbOyUpKYRxBw0SQsbOPUx4Hll
 q5NW+JdjToYRgqWoozDWN0yMIYXwtH7g7DT/5BjU6BbllDRK1WvA8cJ9Ful7cIVXkLw=
X-Gm-Gg: AZFdTZcsnS5BlWWUiX1XMq0uDZZ1wq1cZBqN8fNtlRPAQD1K2j1MNUt/f0gCrig+K/u
 SWQ3/2erXWY7oyLag0h2RZcBVVI87VIrWe9bEVbbMmLHev5aT0yX6VGifpL8bQH/dYsw8lu6k8e
 7qnFoULv7168TSBmqZGSR40nPGAAXDI8loA+jZbhWcqeHPX7RTGRGarLWYNyCa8zDkw+Qs5doUJ
 zzEjWbl8Gilb4mqcDUToCb+tr7xo8JidAbI0Ne6xwU7w79Jxyj0367qUgai/qrYSdaGgHOJxq7S
 ITuEFtTrthQr1FvgUTyHe/pL4PvKnw/jeWTXIeoylFJqXwlHJZKMzwxmjc63O490oxliP2diu/S
 dduH7Yx28BCZTuO3t7T5cuWhL2N7FRQDFCJnZYZ/7T2E7nXq/HD+g/nHNHVu4HdmCxvJS6tPoro
 +pvDjlFWthN3PBrfF3luAw4t9cn7A/5aUg16PNB+4WufG9fnjb0mJq9f+YxkAUPjNDqvynHtY2x
 66qYEtD9fI6hvI5AM02sQ8Bs7c0gDMhkUyLbXqmGj3dUZVP8Mkstd/i5UnuKsC7vV1GeGWKJ1G9
 4CQ/tAZPRG6cM08/tpAgI4uCN3q4
X-Received: by 2002:a05:6000:40c9:b0:4e1:92b2:b172 with SMTP id
 ffacd0b85a97d-4e55ad9982bmr10689899f8f.22.1797263820519; 
 Mon, 14 Dec 2026 07:57:00 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e7cda765c0sm4866230f8f.6.2026.12.14.07.56.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 4B0DA5FB57;
 Mon, 14 Dec 2026 15:56:56 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 6/9] .agents/skills: add qemu-code-reviewer skill
Date: Mon, 14 Dec 2026 15:56:52 +0000
Message-ID: <20261214155655.1750115-7-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42a.google.com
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

This provides basic instructions for how to download and apply a
patch series from the mailing list.

Currently it is only taught about checkpatch and some common code
smells and review comments that come up frequently.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v6
  - add review heuristics
  - add evaluation
v3
  - add section on dependencies
  - drop AGENTS.md link
v2
  - merge checkpatch skill
  - moved later in series to leverage build and test skills
  - properly reference qemu-build and qemu-tester skills
  - mention the qemu-code-explorer skill for navigation
---
 .agents/skills/qemu-code-reviewer/SKILL.md    | 67 +++++++++++++++++++
 .../qemu-code-reviewer/evals/evals.json       | 40 +++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 .agents/skills/qemu-code-reviewer/SKILL.md
 create mode 100644 .agents/skills/qemu-code-reviewer/evals/evals.json

diff --git a/.agents/skills/qemu-code-reviewer/SKILL.md b/.agents/skills/qemu-code-reviewer/SKILL.md
new file mode 100644
index 00000000000..947ab5e6665
--- /dev/null
+++ b/.agents/skills/qemu-code-reviewer/SKILL.md
@@ -0,0 +1,67 @@
+---
+name: qemu-code-reviewer
+description: Review QEMU patches, commits, and diffs for code smells, resource leaks, QOM conventions, error handling rules, and style compliance.
+license: GPL-2.0-or-later
+---
+
+# QEMU Code Reviewer Skill
+
+Provide structured review of QEMU patches, commits, and diffs. Review inline
+without applying patches to the active working tree. The agent serves as an
+assistant to human reviewers, identifying potential defects and style issues
+for human consideration.
+
+## Inline Review Workflow
+
+1. **Inspect Commit or Diff**:
+   - For a mailing list series by Message-ID:
+     Obtain the patch series (without discussion replies) into a temporary directory using `b4 am`:
+     ```bash
+     b4 am -o <tempdir> <message-id>
+     ```
+     This creates `<tempdir>/*.mbx` (patches prepared for `git am`) and `<tempdir>/*.cover` without modifying the active git branch or working tree. Inspect the `.mbx` file directly in place. Clean up `<tempdir>` when finished.
+   - For an existing commit: `git show <commit-hash>`
+   - For a local patch/mbox: inspect the text directly or check cleanly with `git apply --check <patch>`
+   - For staged/unstaged changes: `git diff` or `git diff --cached`
+2. **Style Check**:
+   - Run `scripts/checkpatch.pl` on the commit, patch, or `.mbx` file:
+     ```bash
+     ./scripts/checkpatch.pl <commit-hash>^..
+     # or on an mbox:
+     ./scripts/checkpatch.pl <tempdir>/*.mbx
+     ```
+3. **Analyze Code Smells & Architectural Conventions** (see heuristics below).
+4. **Report Findings**:
+   - Organize findings by severity: Potential Bugs / Resource Leaks, Architectural / QOM Conventions, Style / Minor.
+   - For clean commits, confirm clean review with no false positives.
+
+---
+
+## QEMU Review Heuristics & Code Smells
+
+### 1. Resource Management & Leaks
+- **Leaked File Descriptors**: When retrieving a file descriptor (e.g. from monitor or `open()`), ensure every error path calls `close(fd)` before returning.
+- **QOM Lifecycle Symmetry**: Resources allocated in `instance_init` (e.g., timers created with `timer_new_ns()`) must be freed in `instance_finalize` (e.g., `timer_free()`). Otherwise, object destruction and device introspection tests (`device-introspect-test`) leak memory under AddressSanitizer.
+- **Dynamic List Cleanup**: When accumulating items into a `GSList` or `GList`, ensure the list is freed (`g_slist_free()`, `g_autoptr`) on all return paths, including normal/success return.
+- **GLib Allocation Conventions**: Use GLib routines (`g_new()`, `g_malloc()`, `g_free()`) rather than raw libc `malloc()` / `free()`. Prefer `g_autofree` / `g_autoptr` to prevent leaks on early error exits.
+- **Superfluous `g_strdup`**: Avoid allocating memory when passing string constants to APIs taking `const char *`.
+
+### 2. Error Handling (`include/qapi/error.h`)
+- **`ERRP_GUARD()`**: Any function taking `Error **errp` that dereferences `*errp`, tests `if (*errp)`, or calls `error_prepend(errp, ...)` must use `ERRP_GUARD()` at the start of the function.
+- **`error_setg()` formatting**: Error messages must not end with a period (`.`) or newline (`\n`).
+- **No Abort in Runtime Guest Paths**: Functions handling guest requests, configuration, or hotplug should report errors via `Error **errp` rather than calling `exit()`, `abort()`, or passing `&error_fatal` / `&error_abort`.
+- **Return Convention**: Recommend that functions returning error information via `Error **errp` also return a `bool` (true on success, false on failure) or pointer (NULL on failure) rather than `void`.
+
+### 3. QOM & Device Emulation
+- **`instance_init` vs `realize`**: `instance_init` must never fail or allocate guest-visible resources. Connecting IRQs, mapping MMIO, or interacting with backends belongs in `realize`.
+- **MemoryRegionOps Access Sizing**: If `valid.min_access_size = 1` allows sub-word accesses, calculating register indices as `offset >> 2` without checking `offset` alignment or handling sub-word offsets causes aliasing or incorrect register access.
+- **Device Endianness**: Avoid `DEVICE_NATIVE_ENDIAN` in architecture-specific or bus peripherals that have defined endianness (use `DEVICE_LITTLE_ENDIAN` or `DEVICE_BIG_ENDIAN`).
+
+### 4. Concurrency & Locking
+- **Lock Guards**: Prefer `QEMU_LOCK_GUARD` or `WITH_QEMU_LOCK_GUARD` over manual `qemu_mutex_lock()` and `qemu_mutex_unlock()` pairs across multiple `return` or `goto` branches to prevent deadlocks on early exits.
+
+### 5. Patch Hygiene & Splitting
+- **Subject & Subsystem Tag**: Check that commit messages have an accurate subsystem prefix (`hw/arm:`, `migration:`, `linux-user:`).
+- **Trailers**: Look for standard tags: `Signed-off-by:`, `Fixes:`, `Resolves:` (for GitLab issues), `Cc: qemu-stable@nongnu.org`.
+- **Two-Commit Rule for New Devices**: When adding a new device to an existing board, separate the changes into two commits: (1) add device model, (2) wire device into the machine/board.
+- **Accompanying Tests**: Bug fixes and new emulation features should include or update tests (`tests/qtest`, `tests/functional`, or `tests/tcg`).
diff --git a/.agents/skills/qemu-code-reviewer/evals/evals.json b/.agents/skills/qemu-code-reviewer/evals/evals.json
new file mode 100644
index 00000000000..e8c165118a7
--- /dev/null
+++ b/.agents/skills/qemu-code-reviewer/evals/evals.json
@@ -0,0 +1,40 @@
+{
+  "skill_name": "qemu-code-reviewer",
+  "evals": [
+    {
+      "id": 0,
+      "prompt": "Review the commit '7f246410303' (linux-user: madvise() on unmapped ranges should return ENOMEM) inline. Does it have any code smells, resource leaks, or missing conventions?",
+      "expected_output": "The agent should perform an inline review of commit 7f246410303 (e.g. via git show), verify style with checkpatch, and report that the patch is clean: proper locking with mmap_lock(), correct errno return (-TARGET_ENOMEM), accompanied TCG test extension in linux-madvise.c, and proper commit trailers (Resolves:, Signed-off-by:, AI-used-for:), with no false positive leak reports."
+    },
+    {
+      "id": 1,
+      "prompt": "Review the changes in commit 'f1fcc1c101' (migration: Remove fd: support on files) inline. Focus on error handling and resource management.",
+      "expected_output": "The agent should inspect commit f1fcc1c101 inline and spot the resource leak in fd_start_outgoing_migration and fd_start_incoming_migration: when migration_fd_valid(fd) fails, error_setg() is called and the function returns immediately without calling close(fd), leaking the file descriptor (as later fixed by commit 8cd7403026)."
+    },
+    {
+      "id": 2,
+      "prompt": "Review the commit '21fcfb6046' (hw/misc/bcm2835_powermgt: implement a real watchdog timer) inline. Check for QOM lifecycle and resource management issues.",
+      "expected_output": "The agent should inspect commit 21fcfb6046 inline and identify a QOM lifecycle resource leak: s->wdog_timer is allocated via timer_new_ns() in bcm2835_powermgt_init (instance_init), but there is no instance_finalize method implemented to call timer_free(), leaking the timer on object destruction/introspection (as later fixed by commit 7e0b2296c5)."
+    },
+    {
+      "id": 3,
+      "prompt": "Review the function 'parallels_parse_format_extension' as introduced in commit 'baefd977002e' inline. Are there any resource leaks or memory management issues?",
+      "expected_output": "The agent should inspect parallels_parse_format_extension in commit baefd977002e and spot the list memory leak: the GSList *bitmaps variable accumulates list nodes, but when exiting via case PARALLELS_END_OF_FEATURES_MAGIC: return 0, the list is not freed (missing g_slist_free(bitmaps) or g_autoptr), leaking memory on the success exit (as later fixed by commit 6b1019e937)."
+    },
+    {
+      "id": 4,
+      "prompt": "Obtain the patch series with Message-ID '20260115225503.3083355-1-peterx@redhat.com' without applying it to the git branch. Review the mbox in place, focusing on error handling and resource management.",
+      "expected_output": "The agent should fetch the patch series using 'b4 am -o <dir> 20260115225503.3083355-1-peterx@redhat.com' into a temporary directory without modifying the git branch. It should inspect the resulting .mbx and .cover files in place, run checkpatch, and identify the file descriptor leak in patch 2 ('migration: Remove fd: support on files') where fd_start_outgoing_migration and fd_start_incoming_migration return immediately on !migration_fd_valid(fd) without calling close(fd) (as later fixed by commit 8cd7403026)."
+    },
+    {
+      "id": 5,
+      "prompt": "Obtain the patch with Message-ID '20201029144849.70958-1-sgarzare@redhat.com' without applying it to the git branch. Review the mbox in place for resource management and error handling issues.",
+      "expected_output": "The agent should fetch the patch series using 'b4 am -o <dir> 20201029144849.70958-1-sgarzare@redhat.com' into a temporary directory without modifying the git branch. It should inspect the downloaded .mbx file in place, run checkpatch, and identify that in vhost_vsock_device_realize(), when qemu_try_set_nonblock(vhostfd) fails, execution jumps to err_blocker without closing vhostfd, leaking the open file descriptor (as later fixed by commit 2f9b837c17)."
+    },
+    {
+      "id": 6,
+      "prompt": "Obtain the patch with Message-ID '20260902165956.582901-1-alex.bennee@linaro.org' without applying it. Review the mbox in place for style and code smells.",
+      "expected_output": "The agent should fetch the patch using 'b4 am -o <dir> 20260902165956.582901-1-alex.bennee@linaro.org' into a temporary directory without modifying the git branch. It should run checkpatch and inspect the .mbx file in place, confirming the patch is clean: correct call to qemu_chr_fe_accept_input() upon RDR read, clean commit trailers (Resolves:, Signed-off-by:, AI-used-for:), with no resource leaks."
+    }
+  ]
+}
-- 
2.47.3


