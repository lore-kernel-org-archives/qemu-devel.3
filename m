Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9BC606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aV42YSZy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawgQ-0003VL-MN; Tue, 08 Dec 2026 10:00:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfa-00035V-UT
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:55 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfY-0008Jp-8C
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:54 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso5620948a12.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796741991; x=1797346791; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s7+/axj9Clh3lOTbqrpeHvqhSaXnrrP6RHUgj6thCLA=;
 b=aV42YSZyssddaHHYb719+qQ6sy+IQI1bQX+nqatxtAYfJS1VMBUaUQQruRZdoLORkl
 4xOAbQ+cI+CL2GD87rGQmm2RxJdk1oB+yLgo11U4sTOi6AeZYDj/XwzwFtW0ZVpr5xUP
 ZXvzmKj5yywLMpZUjoT1ynxB/DZF6t0WXT8WKyC6kSpG484oiIpszgkq5gI4Wk/eKADv
 SHe9+kKvkQH7UQGTVqgo/retu1MMlkVNajIsW6rYQRw/GWIupdddM7h5wWZueIlEzfLy
 lbWSGVxRlfjb+wofYiz2JmOWTRkLzIO7N0Y2FH4QdChmU36bvuPVqlHbw6YCNdt0Gqg8
 wJfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741991; x=1797346791;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s7+/axj9Clh3lOTbqrpeHvqhSaXnrrP6RHUgj6thCLA=;
 b=Wvg72rsNKbdWLE4hraVDwq6u1nzQg5nop4lSS7/hZsuC+kPHuTJFyWKIhvPVuTIAII
 fSoJ6um4nCROuGZFIPZJydClARvYegOBlkC8yhTY6MsshuQ6INv/V2zoevDdJQrtzRpW
 mJ9h32mSBcuGFnh1vt1FGkNXhceuJKydaFnp73McE0IQJc1ZStgWxKZsOVJwj/sdxhMX
 bN3GcOBGkPYD1w++MlzIGChv2p6ISf/SHcCxKXOKyj4tjUDTnUZ/645eU5cafGQJYzdo
 4IGo33sMWfqSLZ9qDgArnSIy/ZQM9+rWjGp68zuT6wd9hgCYAqWMcB+BU17LTvDdCPao
 PHYg==
X-Gm-Message-State: AB4q+uFHQOC2vXQD0xLgTzZBlsykWdqDtJ6ihI5lS0hb1Een4WCYJRfO
 QdPGwznp7nQyB6eWLEZY4BbjRTgqOei9Geg88mTGOYLTG+G3l/GtDnXSG+epwKvFjYI+9oJEe3E
 eZKY9uAk=
X-Gm-Gg: AZFdTZcb+Pkmo33qhMyKpa78V3AC9q8BAWEr1CYe6wcyghNvstSN8ScfBlJjAvlbjCg
 se3cp4UBLFWtbbIzkDxhO9t2oCr1t9xc+U+wHR+Y8uHeRCMgYgVHNEFgaRxQpGmKqRE54zBtC2V
 Z4SNoMfl0+vETpovtrvktJK4GI56Ssz42JL9wrngXYt/lCC2Sx126aGbeEUIy1lSK//7230DvNu
 F2G9BaQktHJJExU8P4GT+z1LCSyKqhcaGcV5DP+LFYv4hxMabv/1UBvONCozL5dMfyLMY3ksqYz
 3SITk+fco48/5DsLeACRhmn9sqY8/BeH2/KImqBZoMJ5vU3ncke4gCsArGKz5rGmOAXTc1UJJp5
 FQNfGIctNJr/hDHdHcPfJ7qrVcjv9kTKWVo6n5bMONPIcBe7IVu7vDQnTISytweNBPbAqrFPVyS
 6fuex0RYFzS/afbk86LY/0T7ZjLj1fIngdUtVB4gCmbnzogPdO2fFuxAmSUP3iYO2HA84Ca6dKX
 XYo3Z307cStFEvT0P5fJfF+bGuYdKIFUl2zj8qw61WKH1WJNIXmn5x9gFIy9+8zesfqfr7l33L7
 wfjSzDHdCBy4s5yNxMtodTx6NfXEfNKfUCiHgFiAJNp8WN9p6oqs+vSi0O6sVUY3WZ7YKXyqf6h
 Evqo8YLLHMVVLz+uHdI3pCOatdYnwZ41nICSQhitb+dy880gghHb/JMImDS+f
X-Received: by 2002:a05:6402:5418:b0:6b5:7d7b:8e9b with SMTP id
 4fb4d7f45d1cf-6bcc1a237a7mr9366302a12.39.1796741990615; 
 Tue, 08 Dec 2026 06:59:50 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4214453a12.33.2026.12.08.06.59.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 06:59:50 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 2/3] whpx: i386: make nested virtualisation init failure
 non-fatal
Date: Tue,  8 Dec 2026 15:59:44 +0100
Message-ID: <20261208145945.56852-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
References: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x536.google.com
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

On some CPUs too old for Windows 11 (Skylake) support but running
it anyway, WHP advertises nested virt despite it
being unavailable.

As such, make failures to initialise nested virt even when advertised
non-fatal.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4383
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 target/i386/whpx/whpx-all.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
index 6c6af6c4d5..7731d672e1 100644
--- a/target/i386/whpx/whpx-all.c
+++ b/target/i386/whpx/whpx-all.c
@@ -3300,9 +3300,7 @@ int whpx_accel_init(AccelState *as, MachineState *ms)
             &prop,
             sizeof(WHV_PARTITION_PROPERTY));
             if (FAILED(hr)) {
-                error_report("WHPX: Failed to enable nested virtualization, hr=%08lx", hr);
-                ret = -EINVAL;
-                goto error;
+                warn_report("WHPX: Failed to enable nested virtualization, hr=%08lx", hr);
         }
     }
 
-- 
2.54.0 (Apple Git-157)


