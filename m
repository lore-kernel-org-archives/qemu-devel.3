Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745C5606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GnlEPc/Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM3w-0004eM-CW; Tue, 01 Dec 2026 06:30:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3p-0004VF-Pb
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:13 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3l-0000LV-IP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:13 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so106333375e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124608; x=1796729408; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9QUZA6GKmAsGzjJmX8JMTjYAy56JuEHAYqMz7g+icHo=;
 b=GnlEPc/ZGEZgoYueqAz6PttIKL/7Iur1d1UwD9/HYQgzZSvhAfeapkVv+P/Bmm1Ir1
 JwuXTjZDTJPNExZgCh4QoTP6XGXZSE9NoTkvKlBhT8pZ5/fzaP7FslDaHKl6y5lFaRXp
 /6EX1NRWbHvio6fYgL4+MQIX33JOV3w5W3OnlcLlK1tUvyde5n41rFpJ8RnyKm9Tvhp1
 F4pQkA/urgTQMtcpoNlmj1zUlVrhUsTFOJOoQg6rhzr++fr6Ern+I0AxB3rvd/bSPf5B
 UGExyckGvA2Jmc+dLygyegDx8LD1SO5Hno3Ck1qz2KKWinE1S4wVU7srEWOf+iVUJdEu
 CGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124608; x=1796729408;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9QUZA6GKmAsGzjJmX8JMTjYAy56JuEHAYqMz7g+icHo=;
 b=bMhpXamuuwhCfpuHmdV/DOiNztnCi8GPXZkvXsmbqAO9enQ8Z5JCMnDWPbKTaxFRA8
 QbPXCqUVQtYP3GzuAJQk2j7X4Yb8VQylsx94ACBC3yPUYjNef6dFQZlTZoQaZmz9Pdzk
 7FL1HCCo7QvTCQ7DKultyTztSE48BGgbx4F+FE+lnWIoOHGEJtTJGmnzBkA/xB/dzrMj
 Oc9reg5429CyUKFbGcKk4LPfESZtNV75+0XeinjmwaGQrvxt1IED4S+DwrsZNd1W59sS
 VQpkr989UuAaFUgd0xYVUu6r/apY/7iy+NLZ+pbliOD2udM9DixDUrKp6Xbr4mddpmNI
 b3oA==
X-Gm-Message-State: APuU4Z8M9BlQP952puze8CvVOWYQxo0LyHGhtBb26zU+plIiJ+D5wWkQ
 BkfWRm5nArkRSo3nv6nUKCSw9+mV4/4fKpBFTqMnoVOqtonoO62Uc3VdwE5ZwHzyGS4=
X-Gm-Gg: AZFdTZfB+C0sJYJjri8lc67dfnOg+M7z0thPIPxbgDVKwyKMzCzztFK5DQPhzDifAu0
 PZxyKFDZ58DpOQacXfNEK5hqciPnZnT3eZbuyVoqUoxMWyzQBPjVdVMfzMmWvdaHVoyS/OLqAD0
 J8ZOOVFVQgjYdhXv9RZUIrtRhxlSPv2vAYA9bDd4fNW9fOqKFwDm7YjNHSoBc+e+qOGBPXOROrr
 alR9nPgq5oMDo+IRX02TrzscYQViZ8yh4zklJlq1EX3zL/VaTGSUIBHZD9EtjDnkIeDsYD8Tp+l
 QV7riZGZ60ZLgDt/1camjCtFPwqekeUId4A2fF4sZB0nFeEWb+tk8tAFORFjVKhfZRes0TUjVmZ
 qhZpUoMtIPyEt9Df7MyHQ5XJN/2VuInEhwoKhMZQZhT7BCL/N9GoPCUYjeX0C4qXCT7BFgAdZvB
 Ny5gtFXSLicEK/Qw7OFqgYz6rh0h1otVjSx2aNXMeonlP0CIloWP8MhVA8q5XlFDOyzWYaQFeLA
 t96j2RHGOqcW2xiVdRUAkJi1XqON/MFFLS0a9fvwS93tkbwbwcRAmjXup61lhBDVuYenA4pPpTH
 Z9CEFhwq6L7Cmk2MQ9qEjHY0QvLz
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bb8880f29bmr804001175e9.10.1796124607819; 
 Tue, 01 Dec 2026 03:30:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm539866425e9.4.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:06 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9C66F5F9CE;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 2/6] scripts/tests: add regen-reference.sh
Date: Tue,  1 Dec 2026 11:30:00 +0000
Message-ID: <20261201113005.394788-3-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While we should verify references with real hardware we don't have
hardware for all cases. Since the meson conversion we've made
reference files mandatory so lets include a helper script to make
things a bit easier to update.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v2
  - moved the refs to the next patch
---
 scripts/tests/regen-reference.sh | 87 ++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100755 scripts/tests/regen-reference.sh

diff --git a/scripts/tests/regen-reference.sh b/scripts/tests/regen-reference.sh
new file mode 100755
index 00000000000..0600b56bef8
--- /dev/null
+++ b/scripts/tests/regen-reference.sh
@@ -0,0 +1,87 @@
+#!/bin/sh
+#
+# Regenerate TCG test reference files.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+set -eu
+
+usage() {
+    cat <<EOF
+Usage: ./run $(basename "$0") [-n] <test-name-or-stub>
+
+Regenerate TCG reference (.ref) files for tests matching <test-name-or-stub>.
+This script must be executed from inside a QEMU build directory using the './run' wrapper.
+
+Options:
+  -n         Dry run (print commands without executing or overwriting files)
+  -h         Show this help message
+EOF
+    exit "${1:-1}"
+}
+
+DRY_RUN=0
+
+while getopts "nh" opt; do
+    case "$opt" in
+        n) DRY_RUN=1 ;;
+        h) usage 0 ;;
+        *) usage 1 ;;
+    esac
+done
+shift $((OPTIND - 1))
+
+if [ $# -lt 1 ]; then
+    usage 1
+fi
+
+TEST_PATTERN="$1"
+
+# Must be run using the ./run wrapper which provides MESON_SOURCE_ROOT and MESON_BUILD_ROOT
+if [ -z "${MESON_SOURCE_ROOT:-}" ] || [ -z "${MESON_BUILD_ROOT:-}" ]; then
+    echo "Error: MESON_SOURCE_ROOT or MESON_BUILD_ROOT is not set." >&2
+    echo "This script must be executed from inside a build directory using the './run' wrapper, e.g.:" >&2
+    echo "  cd <build-dir> && ./run \$PWD/../scripts/tests/regen-reference.sh ${TEST_PATTERN}" >&2
+    exit 1
+fi
+
+SRC_ROOT="$MESON_SOURCE_ROOT"
+BUILD_DIR="$MESON_BUILD_ROOT"
+
+# Ensure we are inside the build directory
+if [ ! -f "build.ninja" ] || [ "$(pwd -P)" != "$(cd "$BUILD_DIR" && pwd -P)" ]; then
+    echo "Error: This script must be executed from inside the build directory." >&2
+    echo "Please cd into your build directory and run via './run'." >&2
+    exit 1
+fi
+
+echo "!!! Warning: about to regenerate with TCG !!!"
+echo "You should verify the real hardware generates the same reference files where you can"
+
+# Query meson test list
+TEST_LIST=$(meson test --suite tcg --list "*${TEST_PATTERN}*" | grep -v "plugin")
+
+while IFS= read -r line; do
+    case "$line" in
+        *" / "*)
+            test_name="${line##* / }"
+            case "$test_name" in
+                *-linux-user-*)
+                    arch="${test_name%%-linux-user-*}"
+                    test_base="${test_name#*-linux-user-}"
+
+                    qemu_bin="./qemu-${arch}"
+                    test_bin="tests/tcg/${test_name}.test"
+                    ref_file="${SRC_ROOT}/tests/tcg/${arch}/${test_base}.ref"
+
+                    echo "${qemu_bin} ${test_bin} > ${ref_file}"
+                    if [ "$DRY_RUN" -eq 0 ]; then
+                        "${qemu_bin}" "${test_bin}" > "${ref_file}"
+                    fi
+                    ;;
+            esac
+            ;;
+    esac
+done <<EOF
+$TEST_LIST
+EOF
-- 
2.47.3


