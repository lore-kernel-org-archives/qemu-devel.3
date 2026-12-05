Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A69606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 05:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1X5sw7a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZiGF-0000Gg-10; Sat, 05 Dec 2026 00:24:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xZiGD-0000GT-1l
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 00:24:37 -0500
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xZiGB-0003Z9-Ab
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 00:24:36 -0500
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-84a248254f4so1082782a34.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 21:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796448273; x=1797053073; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SSosNloPcTnsWYotyGAzgzH4WbkOmJHLW99HTPZtmCY=;
 b=x1X5sw7aX0XAWA9STGEAU7iw/JsnQspItq/a+5lT6ZAvgD600prg1riOb3wkhRmz+7
 maklXpQaRLWMmXQS9t6057C3T/YXqYCxyv+zcr7qKwh6x3ziIpOuzxuCIuZMh9mHCwSe
 o26K8l2uN0gI5R4fcGU04AnC9YF+E4jjHOIgviZLpSQq2kHgDo/Ss9bnZtKIXRHoBMjV
 +0jT5PAyioZpUXV9YNyVnx6QRhg07qDoFc2hS3JgsuzjqauVTqHbNusoLIv5YaZSPj5x
 WSJu597+8+nP64bfPD8ArL6ZKYSROF8xGISbXj4zP94IXexYVVwNsBdzEBCpe6I0kZzg
 XDeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796448273; x=1797053073;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SSosNloPcTnsWYotyGAzgzH4WbkOmJHLW99HTPZtmCY=;
 b=1zCFcXjVjXTt8T8qd/ZEEQHXZcbg3NOV+yohi06FLs+VWnHYXEZQtFlroU5eGCgmfA
 nsSkAJXqw/OA223PCRyFy7aN8uVS9OpWRMWJh5Ay3fKMfOIRZfm3GIBF2aawqyv/DxJH
 SAgTl3fvBs5zTiA2X5XD5lIU+KUk3ai9m83+D4TdG3beL+/uFF5JH2Azh2cUz1JQlcaf
 IQ8geqZWoCAFr/z4s9hjdsmv9Qbg9Y8Gn3Y49/K1F6yoVysy5wMW3wo04g3CD/l7GNMt
 zK3NXVvMdmjqf5MTumritqavDK7lMW7KbY0UerOI4j6lDowCDwUklAqKJsxgzdMHW9Ik
 TigA==
X-Gm-Message-State: APuU4Z/Re5uY6QNiE39WgIwvFSkAgG9nt3IP2aBXzjBZp+Z35rVAXUt8
 76d57ALwDBqbjzBcn42k3zjkQxBj+lFdHwjpy7dwGDeKYZvSFEcmT+c3
X-Gm-Gg: AZFdTZfQMGWmQ2r5ats6nCst6wzrPVdma93Lu2UfEQ/mN769A5PoEBhEwIMABv9sVTY
 g+Jl0DrYoqA1AxpmimASCS7VnWHSduDLcHLxsdR8kKD1dVAWGNcUlcBs3MJwM35tomeIxpBZai4
 CANLN4+/PZGTwHx+GgjCZmwQGtM3mJYgxR/n46cyL+z3OzUr24flg8P1eavqZFr4RU94noeWY1y
 r2axdxtKtsnvaFGE5Gb+5UK0whCEhLGhANahEjyVAYx/YmD7O0ARI74RhMC3sqHvYeXbfpDbw7Q
 6fGQxCuPBUNPznq1dut3VOSu2AhtwBdKhmNT9fQl5M2391zjfbBtUavl2y7KxeH+zN2iUlpCdNE
 vvWmTHBZYk6eCmvx5vmawz7Aw4R1TUm2o/1rjDlXc0l8suHnED7jdTVLPZAW+Bz+GNwEPVun+Iv
 w5KrPmP4Lqc9fzztMX6Sp7VIIuLVjjvA5hcyzCvg1+NsfQCSZafy1TRXj9yUFOKj2WCQJG/Rjrc
 LTFE3OYNotELFj7UUyMApGtcWbXV/LEoKO2IxPsMGhkiRJxSOZ8itBwJWvLOzgrPldmZEB26sDD
 3RSNvx07LpQvXNKJwsuiqCL2RA==
X-Received: by 2002:a05:6820:a781:20b0:716:c870:7ee1 with SMTP id
 006d021491bc7-71bf2091d48mr2757902eaf.65.1796448273586; 
 Fri, 04 Dec 2026 21:24:33 -0800 (PST)
Received: from [127.0.1.1] ([2605:ad80:33:509c:1e5b:10ce:2ccf:8cd8])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef128e7fsm4127736eaf.9.2026.12.04.21.24.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 21:24:32 -0800 (PST)
From: Andrew Nguyen <xmphyr@gmail.com>
Date: Fri, 04 Dec 2026 23:21:32 -0600
Subject: [PATCH v4] target/i386: make error message for -cpu host more
 informative
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-4836-cpu-host-error-v4-1-9a365483a944@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFufE2sC/33OzQ6CMAzA8VchO1uzjq/pyfcwHjZWYIk4siHRE
 N7dwUViiMd/k/7aiQXylgI7JxPzNNpg3SNGdkhY1apHQ2BNbCa4KBAxh0ymBVT9E1oXBiDvnQc
 kmWssiddoWNzsPdX2tarXW+zWhsH593pkxGX63xsREGpTc9J5oZVUl6ZT9n6sXMcWbxRbQ+4bA
 jhoxYXWRcbNyfwa6dcQHPeNNP5BkrTRylQZlVtjnucP4xCvUT4BAAA=
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Andrew Nguyen <xmphyr@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796448270; l=3420;
 i=xmphyr@gmail.com; s=20261115; h=from:subject:message-id;
 bh=R/3nwJTzETIZRKDUEEF4Hgdx1/qoURtlf5a6D8hqnIc=;
 b=BnuxlGzmpaoPWeCJWDBUi1tNKzp8DVlWR2Q5d+tuEj1YdAfXeNHM90XrQ1fSqTnBReZVFjfZg
 he3WaTcnRPfDSrTFJD/Y3oAUzzJnKSDRf5VTftHrI5+sGxMcMZBheKZ
X-Developer-Key: i=xmphyr@gmail.com; a=ed25519;
 pk=NNmtCKBlfBcUb+tQiMXr0u4Z3W1r0gSDovSDVTzPWXE=
Received-SPF: pass client-ip=2607:f8b0:4864:20::32a;
 envelope-from=xmphyr@gmail.com; helo=mail-ot1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"-cpu host" by itself is not permitted; an accelerator must be
provided as well. Not only did the original code for this not even
check if an accelerator was not being used, but it also did not list
the accelerators for some host OSs, notably WHPX for Windows.

This change adds a check for a hardware accelerator and adds WHPX and
NVMM to the list in the error message when no accelerator is provided.
This change also moves the list to be returned by a function in an
easier-to-find spot to make appending more hardware accelerators in
the future easier.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4836

Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
---
This is a resolution for issue #4836: 
https://gitlab.com/qemu-project/qemu/-/work_items/4836.  "-cpu host" by 
itself is not permitted; an accelerator must be specified as well. For 
Linux, it is KVM. macOS is HVF and Windows is WHPX.

Previously, QEMU would only tell the user to use either KVM or HVF, essentially excluding
Windows users.
---
The downside of this generic error message is that it encourages the user 
to try every available accelerator they have until -cpu host works. 

I don't think accelerators like Xen classify as hardware accelerators?
It's just a hypervisor. In any case, hwaccel_enabled() only checks HVF, 
KVM, NVMM, and WHPX. 
---
Changes in v4:
- Removed hwaccel_names() of v2
- Generic error message
- Link to v3: https://lore.kernel.org/qemu-devel/20261201-4836-cpu-host-error-v3-1-e8ebdbadc4e7@gmail.com

Changes in v3:
- Coalesced commits and improved commit message
- Link to v2: https://lore.kernel.org/qemu-devel/20261118-4836-cpu-host-error-v2-0-ba02bb640d9d@gmail.com

Changes in v2:
- cpu.c: added a check for hardware acceleration
- cpu.c: replaced the explicit list of hardware accelerators
- hw_accel.h: created function hwaccel_names() to return the list of hw accerlator names
- Link to v1: https://lore.kernel.org/qemu-devel/20261115-4836-cpu-host-error-v1-1-fdf0eb56ba8a@gmail.com

Changes in v1:
- cpu.c:10229: added WHPX to the error message when "-cpu host" doesn't include an accelerator
---
 target/i386/cpu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 40974bee26..16232a25bc 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -25,6 +25,7 @@
 #include "cpu.h"
 #include "tcg/helper-tcg.h"
 #include "exec/translation-block.h"
+#include "system/hw_accel.h"
 #include "system/hvf.h"
 #include "system/mshv.h"
 #include "system/whpx.h"
@@ -10226,9 +10227,12 @@ static void x86_cpu_realizefn(DeviceState *dev, Error **errp)
         return;
     }
 
-    if (xcc->host_cpuid_required && !accel_uses_host_cpuid()) {
+    if (xcc->host_cpuid_required && (!accel_uses_host_cpuid() ||
+        !hwaccel_enabled())) {
         g_autofree char *name = x86_cpu_class_get_model_name(xcc);
-        error_setg(&local_err, "CPU model '%s' requires KVM or HVF", name);
+        error_setg(&local_err, "The '%s' CPU type can only be used with "
+            "hardware accelerators. See '-accel help' for potential options.",
+            name);
         goto out;
     }
 

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261115-4836-cpu-host-error-1e85b17e0f1d

Best regards,
-- 
Andrew Nguyen <xmphyr@gmail.com>


