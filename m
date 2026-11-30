Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37E5606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWI530fX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXvpe-0006gV-5g; Mon, 30 Nov 2026 02:29:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXvpS-0006g0-6N
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:29:40 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXvpQ-0007OJ-Bu
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:29:37 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b5489c6b26so916279a91.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 23:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796023774; x=1796628574; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MNpL57rNG6LVG8KjQREU0BR4TqSfsO2sSYQQhcRepyo=;
 b=wWI530fXommj4+/ZQHrsHoMwfw1rp4U1CJhpS/QxKLsUIegJvYj24I0nG5lDhkOvxx
 0wBAPxsdgF9a+Oc/j+OzxP0uoOJSCR5ynTnKNJFtZTGMdwITVnjXviz+k/x7oqKDzH4d
 bp5anx7Xd7zZUFqDt/wcqNctRC0H/wLzU49FwKzFnSQzm4rUO/8c2/tmeBhLnGeGhBEI
 1qzQeoqjrNCY2WE+BJKUOR7tD/LlujwpSd1+NfJVC3/AEjcIXtyTHSgFu7le/gSgSUbS
 xAu6nz5Cjo0Hdid1StaSM5KwddBIpB3PJRH8751vM/TO+nWgGJ/50xIqHmkj6+2jYzI0
 rAdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796023774; x=1796628574;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MNpL57rNG6LVG8KjQREU0BR4TqSfsO2sSYQQhcRepyo=;
 b=lP9Wn6Y1vQguQqy9LtRL0md/TfbTm7g5aGJonwu+JxDV4yJ9b5F0Xn5uwsLpOY1FOi
 j9zHbWwk4F4qNAo1dSkWHJCZvSaT8gCDNnAm/TLhdZPf6Tqzu1kW2QXYA6ydKHLKYHHF
 uxcFarvySKz4GtBZu5dnyLUThdOaxvVg8a/yNxu6nFOAapJOIHPXxEdIHxm8CcpSvNAp
 0kDiYu9ZNWZgnUzq99S79Mcpf5dqwA7CoOgoXcY18m/o5oBRY8FSHYJS/KWwSbo+6X7r
 gdEeKPFNvjtn9ZmSsYilDplrG6+QUEuu/8I8w/U1InBLHn//Tbhk/P2vVcBY1qd2q6S2
 nh+g==
X-Gm-Message-State: APuU4Z9EFMVU5qRqVQ3HJvBGmpaIVA+NLjHpLO3Oweu28qDb/1OoW/5s
 AG8B+pVzVZCUWReDAaU4PhXKKCdKfzqSFYiC8j94T3JqwHcXwuDr6avS
X-Gm-Gg: AZFdTZcJ4L/0pSpu3HH39YH4CQZUMK48XPpTTqUViaL+429NjmevDlE8A/XoY2N95rC
 huzt6KkP3FcGYesPrVlM75Or1byJd51FpXnEX5gatl4i5HPpjEUkoW4fOTbyLRK+VTiIP+TGbWi
 J5cHFNdlW7929Cn505bsxuV2IiiIC3BG6Pj3inE3CU0uEKJMoPMXVNr7+bLmm6zrXlp85pJt6mk
 R6MT4z+jRSLaJ1mvVZwIk570NvvCvzQAMLT6veBkcuYjK5b0KtuSwgABDgGzxj1o4MFVZPhiQXx
 jHJuMyOKYbEjN3XmM9X5HUpwXQJlHUaXkrFULMtSnvt6hl+KDDDvJXk9wPo7o62wCJRgZ5t0CH+
 iwo2OjyIv3Ar/QKweu7FI9ED389LGkci95c9gB8e0D0KEGZYZ1eFOomcGyE9YvveIcrNk5URSru
 MJTpH4sDsydGHW0nnEnLho6AjA/QFtgn6BJCF5CWTg8U0KtvM/SDrMq8+x5YgUU8XjTY2fl5u7i
 U/XwmFex5mPLbDcWmeB5lsT+GVJiLQpXURRA9Nh8VlWTc/tzcKkuaQC7D+/i4FhUo3Cb/XJf1Hx
 csbBDHeEo52cuhX1CvS/Rx+mPMdTC7zMRY7SWb+WzX3FJmD/wBmD6+WrNz+Bw/rqRKPTl0xE3v9
 jBWG6HdZIhYz1XA4isbdrMhSIomRhF2w=
X-Received: by 2002:a17:90b:5407:b0:3b3:cb22:72d0 with SMTP id
 98e67ed59e1d1-3b41c8fe453mr34572729a91.29.1796023774021; 
 Sun, 29 Nov 2026 23:29:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm53862391a91.17.2026.11.29.23.29.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 23:29:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 07:28:53 +0000
Subject: [PATCH] hw/remote/message: Use address_space_read() and
 address_space_write()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-remote-address-space-rw-v1-1-621fc4a6b4c3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm3SGQgLr2JcjDM/WhOBtIgmh
 Ls76vJbvLeRwxROx2Yjw6qu01gRDg3lWxqvYC3VFCX2IbTChse0gFMpBnf2OWWwvRiSO0RJQfq
 Waj0bBn3/zqfz3/683JGX7472/QOK0a4tewAAAA==
X-Change-ID: 20261130-remote-address-space-rw-e0c4e20a1063
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace address_space_rw() with constant direction arguments with
explicit address_space_read() and address_space_write() calls.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/remote/message.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/remote/message.c b/hw/remote/message.c
index 273f1e0..20d9ddf 100644
--- a/hw/remote/message.c
+++ b/hw/remote/message.c
@@ -156,8 +156,8 @@ static void process_bar_write(QIOChannel *ioc, MPQemuMsg *msg, Error **errp)
 
     val = cpu_to_le64(bar_access->val);
 
-    res = address_space_rw(as, bar_access->addr, MEMTXATTRS_UNSPECIFIED,
-                           (void *)&val, bar_access->size, true);
+    res = address_space_write(as, bar_access->addr, MEMTXATTRS_UNSPECIFIED,
+                              &val, bar_access->size);
 
     if (res != MEMTX_OK) {
         error_setg(errp, "Bad address %"PRIx64" for mem write, pid "FMT_pid".",
@@ -192,8 +192,8 @@ static void process_bar_read(QIOChannel *ioc, MPQemuMsg *msg, Error **errp)
         goto fail;
     }
 
-    res = address_space_rw(as, bar_access->addr, MEMTXATTRS_UNSPECIFIED,
-                           (void *)&val, bar_access->size, false);
+    res = address_space_read(as, bar_access->addr, MEMTXATTRS_UNSPECIFIED,
+                             &val, bar_access->size);
 
     if (res != MEMTX_OK) {
         error_setg(errp, "Bad address %"PRIx64" for mem read, pid "FMT_pid".",

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-remote-address-space-rw-e0c4e20a1063

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


