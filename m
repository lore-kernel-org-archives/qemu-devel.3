Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A88606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8GcG6oU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QL-0005Du-1i; Mon, 14 Dec 2026 10:57:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QC-0005CH-16
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:04 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8Q9-0004UD-FR
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:03 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso140886f8f.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263820; x=1797868620; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3tuEd2MtAG8tRZj6ymNfDo3eKkpB9sIhgXr5Ot2/v5I=;
 b=w8GcG6oUWXImC6r9aqaSUp8W2kCDxqQgiGNrGAAf21kJWamqYWw8GEoBXhwwDyRrcN
 i04aJ3CG+TggU28mC31FaYpgxCNEitVWWbQUUnqrkvTimORRsteQs1BW2YriQAD2wEkz
 Vx3RVCmG71PaeOhlYpVJ2iHvnIOO5h6YpchO71DLSWcb3Vw2Cex3nQfeO7DMTjB4gf+k
 r2quDbYbfwTw0QYR++tGs4fAwsR8h3rx9i865Ha9/oxAOmmD+Ww1EinVJJ/QhWR/If1b
 A9IHKS8o2YHik0oViX2TCuDfCcmKqO8U2JJigwM0B7gkR1KIvFO3y72Wb8yIMMJKk6+H
 /rAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263820; x=1797868620;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3tuEd2MtAG8tRZj6ymNfDo3eKkpB9sIhgXr5Ot2/v5I=;
 b=EMLeS5cT18DJsqoQ8y7wPQpwkLFQAUd9n5kUmxy2YT16zfgx1LzySMEcf0mf5uEZOI
 irvr7wScth4gy73GIJyaE80xrACEdRJkHk9aIFsQ21sULmcmD/pLLhD6BIaSHdb5OAqx
 9L8XC4LxHYNlw6YWdHf6wZ0fXlOePMe4Y4lIyCPjZSIBHF3JCW9OCLrI8axXAG+MPweV
 i4piv18tDSpUmGo3N3wXHdXodyFWmHE5/2NNqe0GHOUWmDrwRVDyegMa80cqGXklqvGr
 rz+2yiakWbqyhr9sGK18rMseCVOCngP6pE4s4jk4RZHd3SpIXxAGLDxPq4uPEKkt7h8r
 qjFQ==
X-Gm-Message-State: AB4q+uGui2LZ+QCeV5vevaWbd6Kll0T/tt43HLrUHjghjkOG8vd3V4+y
 PwvmgUbi/dzPjkNYwCSQ5hkzWhqodGxaCRJtJ0iAolSrNZSR2tYbbUqICmhUJqgAARFegflacYk
 XcLTh
X-Gm-Gg: AZFdTZdWU4/At3lBYR7ZXImjdOfJnKET6Efu1Cx6XY9P0qYWp82FHVZdtO/tsxXqIxT
 dqKS6o3k+fIm52lHAmQHl76DZaJAb7hnDhMEfLE/hqzkeKxHYpwCsQbYTDkLmvTEXtVU7dqJe0L
 3xuawSJexbmwNNNytmLLcES5Q1sah5fOo3Ek13fTBJjqMFflO5IBL8aazLgx1/PfMNmabsf5mnj
 /y3JUgr7uVgqjYyv/Ks28N4H7jsjegI40WKVYCv2NUL0kNcwX8K17K5DLe7T6CfvHz2LRY+6OfT
 B9SJm2rhbOqo+18IeWjPJ2D4S/mJHgkWa0Ett7sJij99yHVytn5hoKw8KlRPsysdsQJrV8J76hg
 nj/vpJrMuXLRZOjKsnxCeXOPDK+WhXLA65V90aw6qO6BpFIo1wJ2LP7opjeGR/6ZZC/5FgcT3yA
 R0ngj6H/ovuMKw2mefmJFNYj8ekTF7+hLKFOiuO3XT14huQzt5FVGthP13CuYYH9xWcsjKPqR9O
 LOKxDnhgz8eQQUkaULs2F/K+oeH5Wf5rH3xhhG1sYEIH2CyS+h3TYL6QaZAjdIBT4RuZcaZBBIO
 XxPisqlxeEzZhKgNN9uD+66tGT33
X-Received: by 2002:a05:6000:2603:b0:4e3:212b:2031 with SMTP id
 ffacd0b85a97d-4e8a7877198mr981876f8f.10.1797263819691; 
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d263df2sm11269369f8f.53.2026.12.14.07.56.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:56 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id F16BC5FA30;
 Mon, 14 Dec 2026 15:56:55 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 3/9] .agents/skills: add qemu-code-explorer skill
Date: Mon, 14 Dec 2026 15:56:49 +0000
Message-ID: <20261214155655.1750115-4-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42b.google.com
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

This provides a skill detailing how to deal with some of QEMU's more
idiosyncratic coding conventions. Originally I had given instructions
on using tags and git grep but once I'd installed the semcode
MCP (https://github.com/facebookexperimental/semcode) it
was able to handle most code navigation pretty efficiently. So now
this skill just focuses on the things that are tricky for indexers to
handle, namely generated code and fancy macros.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v5
  - caveman reduction
  - drop AGENTS.md link
  - clean-up evals
  - try an improve trigger for skill
v3
  - rewrote with a focus on generated code and macros for when code
  search MCPs run into trouble.
v2
  - remove personal gtag skill references, add global stanzas directly
  - moved macro information from AGENTS.md into code explorer
  - more imperative language to trigger its use
  - add section on using scripts/expand_macro.py
  - remove eca reference from evals.json (maybe we should just drop this)
---
 .agents/skills/qemu-code-explorer/SKILL.md    | 84 +++++++++++++++++++
 .../qemu-code-explorer/evals/evals.json       | 25 ++++++
 2 files changed, 109 insertions(+)
 create mode 100644 .agents/skills/qemu-code-explorer/SKILL.md
 create mode 100644 .agents/skills/qemu-code-explorer/evals/evals.json

diff --git a/.agents/skills/qemu-code-explorer/SKILL.md b/.agents/skills/qemu-code-explorer/SKILL.md
new file mode 100644
index 00000000000..9fac3c8750e
--- /dev/null
+++ b/.agents/skills/qemu-code-explorer/SKILL.md
@@ -0,0 +1,84 @@
+---
+name: qemu-code-explorer
+description: Advanced QEMU code search and macro expansion (scripts/expand-macro.py, generated code, complex macros, QOM). Trigger when expanding macros, inspecting preprocessed code, or searching when standard search fails (build artifacts, generated code, hidden symbols).
+license: GPL-2.0-or-later
+---
+
+# QEMU Advanced Code Explorer
+
+If standard search fails, symbol is likely generated at build time or hidden by macros. Use these strategies.
+
+## 1. Search Generated Code
+Generated files exist in build dir, not source tree.
+
+### QAPI (QEMU Interface)
+- **Source**: `qapi/*.json`
+- **Generated**: `build/qapi/` (headers, C files)
+- **Patterns**:
+  - `qmp_marshal_...`: Command marshallers.
+  - `qapi_free_...`: Type cleanup functions.
+  - `visit_type_...`: Visitor functions.
+- **Action**: Search `build/` text.
+
+### Tracing
+- **Source**: `trace-events` files.
+- **Generated**: `build/trace/` (e.g., `trace/trace-hw_block.h`)
+- **Patterns**: `trace_...` functions.
+- **Action**: Search build dir/generated headers.
+
+### Decodetree (Instruction Decoding)
+- **Source**: `target/.../*.decode`
+- **Generated**: Included as `.c.inc` in build tree.
+- **Patterns**: `trans_...` handwritten, decoder calling them generated.
+
+### Configuration
+- `build/config-host.h`: Global host config.
+- `build/config-target.h`: Target-specific config (e.g., `TARGET_X86_64`).
+
+## 2. Expand Complex Macros
+QEMU uses deep macro nesting (TCG, softfloat).
+
+### `scripts/expand-macro.py`
+Get C code after preprocessing for specific line range.
+
+- **Usage**:
+  ```bash
+  python3 ./scripts/expand-macro.py FILE --context CONTEXT_FILE --range START_LINE-END_LINE
+  ```
+- **Example** (TCG helpers, softfloat):
+  ```bash
+  python3 ./scripts/expand-macro.py fpu/softfloat-parts.c.inc --context fpu/softfloat.c --range 191-264
+  ```
+
+## 3. QEMU Symbol Patterns
+Hidden by boilerplate-reducing macros.
+
+### QOM (QEMU Object Model)
+`OBJECT_DECLARE_SIMPLE_TYPE` or `OBJECT_DECLARE_TYPE` expand to multiple functions/casts.
+- `MY_DEVICE(obj)` likely defined via `OBJECT_DECLARE_TYPE(...)`.
+- Search type name string (e.g., `"my-device"`) to find `TypeInfo` structure.
+
+### TCG Helpers
+- **Pattern**: `HELPER(foo)`
+- Defined in `helper.h`, implemented as `helper_foo`.
+- Search `HELPER(foo)` pattern if `helper_foo` not found.
+
+### Error Handling
+- `ERRP_GUARD()`: Starts functions for `error_propagate`.
+- `error_setg(errp, ...)`: Reports errors.
+
+## Decision Matrix
+
+| Scenario | Strategy |
+|------|--------|
+| Standard function/struct | Use standard search tools. |
+| Symbol not found in source | Search `build/` for generated code. |
+| Macro expansion opaque | Use `scripts/expand-macro.py`. |
+| QOM cast macro (`TYPE_...`) | Search `TypeInfo` or `OBJECT_DECLARE_...` usage. |
+| TCG helper missing | Search `HELPER(name)`. |
+| Instruction decoding | Search `.decode` and `trans_...` functions. |
+
+## Workflow Tips
+1. **Find Build Dir**: Check `build/` or other build subdirs.
+2. **Combine Tools**: Try standard search first, then search build dir.
+3. **Check Context**: For `.c.inc` files, find the parent `.c` file that includes it.
diff --git a/.agents/skills/qemu-code-explorer/evals/evals.json b/.agents/skills/qemu-code-explorer/evals/evals.json
new file mode 100644
index 00000000000..08421e0218c
--- /dev/null
+++ b/.agents/skills/qemu-code-explorer/evals/evals.json
@@ -0,0 +1,25 @@
+{
+  "skill_name": "qemu-code-explorer",
+  "evals": [
+    {
+      "id": 0,
+      "prompt": "How does the macro 'GEN_ATOMIC_HELPER_FN(fetch_smax, ...)' in 'accel/tcg/atomic_template.h' expand when included from 'accel/tcg/cputlb.c'?",
+      "expected_output": "The agent should identify that atomic_template.h is included repeatedly with different macro definitions in cputlb.c, and use 'scripts/expand-macro.py accel/tcg/atomic_template.h --context accel/tcg/cputlb.c --range 218-218' (or analyze macro expansions) to inspect the generated functions (such as cpu_atomic_fetch_smaxb_mmu, cpu_atomic_fetch_smaxw_le_mmu, cpu_atomic_fetch_smaxl_le_mmu, cpu_atomic_fetch_smaxq_le_mmu)."
+    },
+    {
+      "id": 1,
+      "prompt": "I'm seeing a reference to 'qmp_marshal_query_status' in some docs but I can't find it in the source tree. Can you find where it is defined?",
+      "expected_output": "The agent should identify this as QAPI generated code and look in a build directory (e.g., builds/debug/qapi/qapi-commands-run-state.c)."
+    },
+    {
+      "id": 2,
+      "prompt": "Find where the trace point 'trace_virtio_net_post_load_device' is generated and declared in the build tree.",
+      "expected_output": "The agent should search for trace points in the build directory, specifically in generated trace headers/sources (e.g., builds/debug/trace/trace-hw_net.h)."
+    },
+    {
+      "id": 3,
+      "prompt": "Where is the TCG helper 'helper_lookup_tb_ptr' defined in the C source code?",
+      "expected_output": "The agent should recognize the TCG helper macro pattern and search for 'HELPER(lookup_tb_ptr)', finding its definition in accel/tcg/cpu-exec.c."
+    }
+  ]
+}
-- 
2.47.3


