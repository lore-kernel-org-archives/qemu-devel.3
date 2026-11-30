Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453FB606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dShEu6/3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7oU-0002YQ-F9; Mon, 30 Nov 2026 15:17:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nj-00027A-QB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:16:49 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nc-0003ZX-0i
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:16:39 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso101057725e9.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796069786; x=1796674586; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3SxkjN7pJLG51kHGvwtC//rz3oh/sVmK9gm/E1cu04g=;
 b=dShEu6/3arfuGtHEXeXD4/QCCoTS+JBen8Yi8R6vxOkKHRyzBWCJCBIf9zmMNQV8EF
 IFLQjrNCPZtLqgUFj9iJgWHL50yXj/slLf89nh3VvWDpb8CQlu2xTIz0dUBbi7KoDYyb
 o62B9MlPthPCPh0F1wQwDOqAQL0GVghWqz9b2tRf1ZsUWBg4WCZvWc8uabw9WbTwnbLj
 yQHkxw4Maq67d6Zuu6aSBYFTXywDo2rVwAJOiPLzVA+etvTKirlfzBeQrWfBl5VjhU+y
 185yIjyY/GxCKQLVCVJkJThOHhN6xwxK1eMYfdEx2nhbKOBEVCqRrXzMgg6jn5Ur5kX7
 csLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796069786; x=1796674586;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3SxkjN7pJLG51kHGvwtC//rz3oh/sVmK9gm/E1cu04g=;
 b=aG0r1gv+1qWlcPXxHC3xPWfZA2I/kLA5IYtaDxl3txXbbx0CLfS8w7tDizSaJdGgg7
 VwkSk2Lk1xcT3+2EhBfqHyAMJT6OyGaNsYBGfIMoB7UQDpimD7lxa7ADn5Osqpv4FOYp
 hfygW3xQbcZx+j7cpo86ohyU5PxCO+H0BUfnsaTZTFmQOPhIyDhhX1VfBw6e3d2CAjGY
 W2Kol/o7wMXVhFjC71txxuvZbi3YDanweMiW/2T6boQj6W468hS1YoM7NAIXnZAoxbn+
 6bocGMX3TXb7n1X/dO9BhVWSO0JYihPjQPgB4Sbx2HbkNMq123lUZXAKKAsESSsGlg4g
 LdrQ==
X-Gm-Message-State: APuU4Z9n+r+vaiWJY9+a2jkQf1fznMm74j5EOu/7UsOJ6J32q0Z1zjmu
 KhPIO3adYsyosqCmp64us6Lq1CosdmoL0oqwKBpTABSfY9RRjsoHpBMEPYv49JLZNXg=
X-Gm-Gg: AZFdTZd+H3Tu0S1EoDPSf0R7LQwQCdWOEMZ5LjKzetxRaUCgrhfuioda7NTY3dgtmed
 f9tnrapOLgGrgD2QzbBEflPnxxl25wHhQZ9J9ym5zrwHMYU9RmOg+a4uZ4HdtN500AyV/9h5zvh
 e5YzsNiWhbwLBn0RkquLEz+vZE8MWj1VejqQx0irxxLwONY1vIgrPFoHyxDVVo5a//FGSXBEmH1
 GTd+tgMCHOkhS2TTmP+33CQm2k4MOhL0Av1V6dvBs9XEOt3/2gb+fVsfWn6WIrak5Xn+iNUJi1d
 2c2XgWAL2fOG0+AkEnhLrzjGIk3cXhYvViuPZ2ffHz8BXzILSxPDRt5tV7xeL6JHdTynjmOYg4t
 MUOHUssH/cBfbL+bRLWxEAr68fmf7PTx+6n/2j9aR726mhuxCSkIyGqGptAtFuiiu56at2NBN+S
 2sKt1NfB4c+ZrJw+OSTKgmYU3MS3oam/ZPlRMomePpJL/ZNSqLAcspUss2PyxmzRI2Yen2m5Xuq
 nCLFQBCmI59r9JjxyrSJkQQAGippZLP0/uVeKZ5PwAQEAe6gJWuKQfzY2L9LwrnM0FhuGAMCHi+
 jDiBqRWpw7tOUsCwP2SKKxADVjQIBclASTS0ryTRAChrNNSxMA==
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bb887c994cmr660115315e9.2.1796069786123; 
 Mon, 30 Nov 2026 12:16:26 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb39dd4e7sm278329275e9.0.2026.11.30.12.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:16:24 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 8EAE15F9CE;
 Mon, 30 Nov 2026 20:16:23 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>, Laurent Vivier <laurent@vivier.eu>,
 Song Gao <17746591750@163.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>, Helge Deller <deller@gmx.de>,
 Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Chao Liu <chao.liu@processmission.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bibo Mao <maobibo@loongson.cn>
Subject: [PATCH 2/4] scripts/tests: add regen-reference.sh
Date: Mon, 30 Nov 2026 20:16:20 +0000
Message-ID: <20261130201623.159433-3-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130201623.159433-1-alex.bennee@linaro.org>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While we should verify references with real hardware we don't have
hardware for all cases. Since the meson conversion we've made
reference files mandatory so lets include a helper script to make
things a bit easier to update.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 scripts/tests/regen-reference.sh   | 87 ++++++++++++++++++++++++++++++
 tests/tcg/mips64/float_madds.ref   | 64 ++++++++++++++++++++++
 tests/tcg/mips64el/float_madds.ref | 64 ++++++++++++++++++++++
 tests/tcg/mipsel/float_madds.ref   | 64 ++++++++++++++++++++++
 tests/tcg/or1k/float_madds.ref     | 16 ++++++
 tests/tcg/ppc64/float_madds.ref    | 64 ++++++++++++++++++++++
 tests/tcg/riscv64/float_madds.ref  | 64 ++++++++++++++++++++++
 7 files changed, 423 insertions(+)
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
diff --git a/tests/tcg/mips64/float_madds.ref b/tests/tcg/mips64/float_madds.ref
index 2020c65d18e..b6eb0463eeb 100644
--- a/tests/tcg/mips64/float_madds.ref
+++ b/tests/tcg/mips64/float_madds.ref
@@ -190,6 +190,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding upwards
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -382,6 +398,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-148:0x00000002) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000400000000000000p+52:0x59800002) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000400000000000000p+100:0x71c00002) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
 ### Rounding downwards
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -574,6 +606,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding to zero
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -766,3 +814,19 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
diff --git a/tests/tcg/mips64el/float_madds.ref b/tests/tcg/mips64el/float_madds.ref
index 2020c65d18e..b6eb0463eeb 100644
--- a/tests/tcg/mips64el/float_madds.ref
+++ b/tests/tcg/mips64el/float_madds.ref
@@ -190,6 +190,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding upwards
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -382,6 +398,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-148:0x00000002) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000400000000000000p+52:0x59800002) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000400000000000000p+100:0x71c00002) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
 ### Rounding downwards
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -574,6 +606,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding to zero
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -766,3 +814,19 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
diff --git a/tests/tcg/mipsel/float_madds.ref b/tests/tcg/mipsel/float_madds.ref
index 2020c65d18e..b6eb0463eeb 100644
--- a/tests/tcg/mipsel/float_madds.ref
+++ b/tests/tcg/mipsel/float_madds.ref
@@ -190,6 +190,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding upwards
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -382,6 +398,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-148:0x00000002) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000400000000000000p+52:0x59800002) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000400000000000000p+100:0x71c00002) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
 ### Rounding downwards
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -574,6 +606,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding to zero
 op : f32(nan:0xffffffff) * f32(nan:0xffbfffff) + f32(-inf:0xff800000)
 res: f32(nan:0x7fbfffff) flags=INVALID (0/0)
@@ -766,3 +814,19 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
diff --git a/tests/tcg/or1k/float_madds.ref b/tests/tcg/or1k/float_madds.ref
index 2c7c35c8b47..b94d65c19e4 100644
--- a/tests/tcg/or1k/float_madds.ref
+++ b/tests/tcg/or1k/float_madds.ref
@@ -190,3 +190,19 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=OK (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=OK (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=OK (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=OK (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=OK (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=OK (39/0)
diff --git a/tests/tcg/ppc64/float_madds.ref b/tests/tcg/ppc64/float_madds.ref
index e66917cb801..a2f236127fd 100644
--- a/tests/tcg/ppc64/float_madds.ref
+++ b/tests/tcg/ppc64/float_madds.ref
@@ -190,6 +190,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding upwards
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/0)
@@ -382,6 +398,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-148:0x00000002) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000400000000000000p+52:0x59800002) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000400000000000000p+100:0x71c00002) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
 ### Rounding downwards
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/0)
@@ -574,6 +606,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding to zero
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/0)
@@ -766,3 +814,19 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
diff --git a/tests/tcg/riscv64/float_madds.ref b/tests/tcg/riscv64/float_madds.ref
index 5fe00031203..f534cdf7be3 100644
--- a/tests/tcg/riscv64/float_madds.ref
+++ b/tests/tcg/riscv64/float_madds.ref
@@ -190,6 +190,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding upwards
 op : f32(nan:0xffa00000) * f32(nan:0xffc00000) + f32(-inf:0xff800000)
 res: f32(nan:0x7fc00000) flags=INVALID (0/0)
@@ -382,6 +398,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-148:0x00000002) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000400000000000000p+52:0x59800002) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c200000000000000p-15:0x38059be1) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001200000000000000p+100:0x71880009) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000400000000000000p+100:0x71c00002) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
 ### Rounding downwards
 op : f32(nan:0xffa00000) * f32(nan:0xffc00000) + f32(-inf:0xff800000)
 res: f32(nan:0x7fc00000) flags=INVALID (0/0)
@@ -574,6 +606,22 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345ca00000000000000p+123:0xfd29a2e5) flags=INEXACT  (39/0)
 ### Rounding to zero
 op : f32(nan:0xffa00000) * f32(nan:0xffc00000) + f32(-inf:0xff800000)
 res: f32(nan:0x7fc00000) flags=INVALID (0/0)
@@ -766,3 +814,19 @@ op : f32(0x0.00000000000000000000p+0:0000000000) * f32(0x1.00000000000000000000p
 res: f32(0x0.00000000000000000000p+0:0000000000) flags=OK (31/0)
 op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.00000000000000000000p-149:0x00000001) + f32(0x1.00000000000000000000p-149:0x00000001)
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
+# Issue 5023
+op : f32(0x1.fffffe00000000000000p+127:0x7f7fffff) * f32(0x1.00000000000000000000p+1:0x40000000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
+res: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) flags=OK (33/0)
+# Gist cases
+op : f32(0x1.00000000000000000000p+100:0x71800000) * f32(0x1.00000000000000000000p+100:0x71800000) + f32(-inf:0xff800000)
+res: f32(-inf:0xff800000) flags=OK (34/0)
+op : f32(0x1.fffffe00000000000000p+23:0x4b7fffff) * f32(0x1.00000400000000000000p+28:0x4d800002) + f32(0x1.fc000000000000000000p+5:0x427e0000)
+res: f32(0x1.00000200000000000000p+52:0x59800001) flags=INEXACT  (35/0)
+op : f32(0x1.84ae3000000000000000p+125:0x7e425718) * f32(0x1.60000000000000000000p-141:0x00000160) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.0b37c000000000000000p-15:0x38059be0) flags=INEXACT  (36/0)
+op : f32(0x1.00001000000000000000p+50:0x58800008) * f32(0x1.10000000000000000000p+50:0x58880000) + f32(0x1.00000000000000000000p-149:0x00000001)
+res: f32(0x1.10001000000000000000p+100:0x71880008) flags=INEXACT  (37/0)
+op : f32(0x1.00000200000000000000p+50:0x58800001) * f32(0x1.80000000000000000000p+50:0x58c00000) + f32(-0x1.00000000000000000000p-149:0x80000001)
+res: f32(0x1.80000200000000000000p+100:0x71c00001) flags=INEXACT  (38/0)
+op : f32(0x1.83bd7800000000000000p+4:0x41c1debc) * f32(-0x1.c0000000000000000000p+118:0xfae00000) + f32(-0x1.34410800000000000000p-2:0xbe9a2084)
+res: f32(-0x1.5345c800000000000000p+123:0xfd29a2e4) flags=INEXACT  (39/0)
-- 
2.47.3


