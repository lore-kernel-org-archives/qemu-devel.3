Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87695606A338
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mnAPINPA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1EJ-0001w6-8s; Mon, 30 Nov 2026 08:15:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EG-0001uS-6Q
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:36 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EE-0005O3-49
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:35 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so133349875e9.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044532; x=1796649332; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MCbRCUg4w8SJ9EsXbuddzBhsQTl0oqHyurrYrJftPgw=;
 b=mnAPINPA4idqx02+DQDvkZhX6IqmNbizDOFENO+4NQOKtMB/jBZq7tS6PnfmdiqFPR
 tWf9NxR56PvWWkGd1UHQg0UddfwI0GXFmc0HRlGguQqbWOzIBMYO2zFTlNUT5LRnQzOY
 TykbZI0FLYxILgQin1BeTImoqS6JO24e2wr6+rwu9d1wtSCjbO7uzAX6fCX9f7CDTyYQ
 JJM/8X0P0N84QThJqGqB2V7Pq0XFExS3mg/UJneCy/duIXl9dT4zH/fCkUC61XFyffq2
 jKmOvPiVX3tnKN+1aHTgKOAr8NIM0c7sli+k9fkQBAuAzPdECj7RqTu7+Jfv2vRSiDYB
 tx8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044532; x=1796649332;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MCbRCUg4w8SJ9EsXbuddzBhsQTl0oqHyurrYrJftPgw=;
 b=dGQ02OjuZey9SpV7tj+R+0ez5fTtJki4USSjg6UwrYZhQ3ARYgUnkeejmV7NhVqx5x
 +kq7LxxjyZlwmB8Ic0eTbyXDXcBKA+QZGLo6rr6heaDUklcfW87iZ0kK2wnPOXczJHTI
 uG/yhYfVcodQ7E/AkdRJlfTKlbcHv/JIyWu/dVMr5CRYNwU5ayvKePn9QYBFwlgUfkeU
 6nCU+yGw+xGmEzbLFs0ZpkWdP3bqhytq0/jDPeu+bAaaIW/KsrDaCOraRj9NH0cPHdc9
 OnFtPt8cWc7I0Y9n6kBRiA3zac3LGtQgM1yruYC0mGNwqwLHeUV0IlPOx/5sJ2kL4hA5
 m60g==
X-Gm-Message-State: APuU4Z8iwICcHBhb+KswsvK9Oia1BdT1Jse0uVSrCdymkK6zpubCIA1k
 Z5JZ4Gs9PvsX/vJt+5h4dmrI3f7CWr298dTuAH0UeOi6R08QSoqHwipj/Ayt1XTwxHw=
X-Gm-Gg: AZFdTZeT5MXZOobYKGTGfgMMvoEagGkVdDqoGYd5xnn/wliHFKY4et8IptCy4zMK9s8
 IM22viMe5k9qVDVUDIeo0dLW04GZuYuleQ3bXqxb0Gwp+scTVJe/5c3dlTQRuSOBeH9F5TCEX10
 KQwr41WZABOuSPskPY3gX89ZnHv/1/1pkEGOeb2i1N1YBTJyc2DVrTmF0eK5mn4pl3EahCPzmXi
 weHBiin0LvlUeeFyRSQO1oV/YA5W+NUu8UigiNcMSDPXEXzPXbbVcC/TKUQ1+uGYu9SRxv0X4Pj
 JmdW/Qs/pBB6eYxxI/eLsbIZMitq1rfnhxYVPFNgdh20mMf/6B3Po/kzDSxWJQzBE2wdrRFIH6r
 UZLLYU+yVfCCANBI1gS6xnCTEc+UxuRlt6zpdtYkvNC/YknoKOBmsHkfTbeNBvGK1UjysSafsSa
 RfmC6LJbWhx+XIw+lM9rXYThK2/e1NL4TsR/kJWtefuU94WufzLKd5XGgP7HaTyRNOZVQ+M5O1M
 +F2L+IBfhZpM5IR/azE45Ri35y9A65M0sc85MKZEsCSHXFpkyF3fgFkITr3+jQrC0SVt2fA5FYn
 hl3tBtqqMYvwFbHaA0X5cH7j6eV2
X-Received: by 2002:a05:600c:491e:b0:4bb:5f12:336a with SMTP id
 5b1f17b1804b1-4bb8614f0d8mr518460905e9.10.1796044532552; 
 Mon, 30 Nov 2026 05:15:32 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dcf9sm63507843f8f.32.2026.11.30.05.15.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:29 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id D32BA5FE3E;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Brad Smith <brad@comstyle.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 6/8] tests/qtest: remove unused prctl/procctl headers
Date: Mon, 30 Nov 2026 13:15:21 +0000
Message-ID: <20261130131524.35590-7-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
References: <20261130131524.35590-1-alex.bennee@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brad Smith <brad@comstyle.com>

Commit 6cbde91a2758 ("tests/qtest: use prctl(PR_SET_PDEATHSIG) as
fallback to kill QEMU") added <sys/prctl.h> for PR_SET_PDEATHSIG on
Linux, and commit 49e9f8644b03 ("qtest: kill orphaned qtest QEMU
processes on FreeBSD") added <sys/procctl.h> for PROC_PDEATHSIG_CTL
on FreeBSD. Those calls were later replaced by -run-with
exit-with-parent=on, but the headers were left behind.

Remove them.

Signed-off-by: Brad Smith <brad@comstyle.com>
Message-ID: <awPwS_xYsv2v9oKu@humpty.home.comstyle.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Message-ID: <20261126143607.2374676-7-alex.bennee@linaro.org>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
index b859ff728bf..739ae034178 100644
--- a/tests/qtest/libqtest.c
+++ b/tests/qtest/libqtest.c
@@ -21,12 +21,6 @@
 #include <sys/wait.h>
 #include <sys/un.h>
 #endif /* _WIN32 */
-#ifdef __linux__
-#include <sys/prctl.h>
-#endif /* __linux__ */
-#ifdef __FreeBSD__
-#include <sys/procctl.h>
-#endif /* __FreeBSD__ */
 
 #include "libqtest.h"
 #include "libqmp.h"
-- 
2.47.3


