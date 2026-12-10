Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23CD606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQAB5bW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xba26-0000Xi-TP; Thu, 10 Dec 2026 04:01:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xba24-0000XZ-JF
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:01:44 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xba21-0001EM-7E
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:01:43 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so1127244a91.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 01:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796893299; x=1797498099; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=W3RY8w5t9qlgugjLq+plml0iL55OhjOpgFYrsS+XNHU=;
 b=CeQAB5bWD31nXhfTQBPJVzXhLyH3Mz5nc8iNGVqwRjpU+Y/p38i3k0Y/LeFQrhm8Ce
 QC/fD01b40XV7TvyiBkhv+4DO7WB80DmG3uLkRD19qZBqkV8x4nWW2hakCLrYUhn3p+/
 HTjht8kNXTW2PkeAWlE6RroHY5usg1xVli6JunlZhHyMKmeF92FhgmfcOpeGsGi27s4Z
 hIzlei57QfDh0MkbadvYgaDAP8kPStk8L1wGBg65JmFsyXOXPDITf8iARXeMQibpCyNw
 EaeUBx8dMoxM8kYivL9AJl5e8Ie+PJIwYQ/sz2O7A3rKkJq9Y2Ea90JQNuAekEFIB7qS
 /QRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796893299; x=1797498099;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=W3RY8w5t9qlgugjLq+plml0iL55OhjOpgFYrsS+XNHU=;
 b=mfwlAuXJsfAihg5uDd+Ns9JtrtrhETZE7m0l1iGVV12RuY0dp+eIRU0zXsT9pR71uW
 BG0Vdg26SdoDTy4p16Rr+zyBCaWQBguNswFljaeP3eekLKWYo5p4EG9g+M1ZCStm0mHZ
 E7X0debeHpyDTHhe5+SFzHm7yP5W/bxHoXUDLf8Q20TOzOX/Qik16x5I3ozHnk6Jlo/a
 wxy7E5wKKAHC8qZE3nQ7+hvk089o/j8Ki3gJRy/9rC56TstYOcrGdY1+XAiX0SxlDjg9
 1SGxKROZWDiOut54mV93iXeyykxfLAb/lLXWgP72/pAoeWuIgQhBY96wqau9FHtsTFaj
 PQaQ==
X-Gm-Message-State: AB4q+uFMPEUoZa/f9A/wh3IVQHPa+M6yH9uRcAzMgJ/y6avN3fbIQHOo
 w7URWpMFZqCB3w7mMVuoVIMXYyTsmDgh+izp+Yx/yXm9g8946Xfh+38E4FnocIrt1fs=
X-Gm-Gg: AZFdTZd8fmFBlcNDJBqOFVxwwXavz/88HyxJzRFTg0xhrsQ/sY2Oi3ZvX9epshNsPZ4
 fgrIzooHijFH2o3Xkawv/j+0BLsDhhaUh5lSxV0st8cBi3anlFRoZ2jXH0q4+5cJZoKYYnOVlPd
 oYZlXCCd1m9RAm3JYMN15cuCsWT+bDlZQd6h7sUfvseH+gOqve3XL4lVQj703UEvJGPv/AZ+znu
 gbivikM/SDM+tnW/12v+y8w3URdJbdpkFOyCwlvKnGUNM0G2QZltJL4+kDY/kaSR3uXsrPh0s7f
 Qb0dMLmHiV5ET+PFlAVMOPv4EfNwCpV4V4i1liLF/esjKBkME8YWTpFNUAt4y1MzL0Awtm95l/u
 C/X7Sb4gUePYUXLrXHwj8VCK/zsSj137MK3265+RU+x4aQ3EBFO9Q6VyvoaYGcbexUOVe5grFoc
 JiB0coSVrbv8bez1L5tN1QKU7nUuU3PrzFY10ovLYSGVzRqb9bX0sFUTrliwLo+0cI/fgw1wRed
 3v3EwTgf/ZsBcS5mOryDCVSikvQXQ4ugtndK34IKDU5iBKRmprs1gZkuVRxALRoK6gCi6Xj0lHy
 ijKNTLl2BFpgC9mdlqcq9aH1A55kQbOZ628k7zs7oJ1h+ia6JebV+Y1MeqO+8I6KKOsN
X-Received: by 2002:a17:90a:757:b0:3b4:9a2:9a2f with SMTP id
 98e67ed59e1d1-3b86f35a66emr4202184a91.14.1796893299079; 
 Thu, 10 Dec 2026 01:01:39 -0800 (PST)
Received: from [127.0.1.1] ([2402:e280:3e29:628:9418:94e5:7d20:7152])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8a065e003sm2481602a91.16.2026.12.10.01.01.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:01:38 -0800 (PST)
From: Chaitanya Dhere <dherechaitanya@gmail.com>
Date: Thu, 10 Dec 2026 14:31:35 +0530
Subject: [PATCH] net/stream_data.c: Fix virtio link update segfault
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-fix-segfault-virtio-link-v1-1-0fd52b764992@gmail.com>
X-B4-Tracking: v=1; b=H4sIAG5qGmsC/yXMQQqDMBCF4avIrDuQSYtCr1K6SHSioxJLJoog3
 r1pXX7w3n+AchJWeFYHJN5EZYkFdKugHVzsGaUrBmtsTZYMBtlRuQ9unTNukrIsOEuc0BDfg3d
 NRw8P5f5JXLb/9Ot9WVc/cpt/PTjPL5MnCFp8AAAA
X-Change-ID: 20261210-fix-segfault-virtio-link-01e3fba7d14b
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, 
 Chaitanya Dhere <dherechaitanya@gmail.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=dherechaitanya@gmail.com; helo=mail-pj1-x102e.google.com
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

When the link is down and is brought up again, a qemu
segmentation fault is observed. This is because the
iochannel becomes NULL when the link is down and a
receive operation is attempted with a NULL io channel.

Check for the validatity of the io channel before
doing a receive operation. Drop the request if no valid
io channel d->ioc is available.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/2795

Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
---
 net/stream_data.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/stream_data.c b/net/stream_data.c
index 73b45da9fe..689fb034b8 100644
--- a/net/stream_data.c
+++ b/net/stream_data.c
@@ -46,6 +46,11 @@ ssize_t net_stream_data_receive(NetStreamData *d, const uint8_t *buf,
     size_t remaining;
     ssize_t ret;
 
+    if (d->ioc == NULL) {
+        /* When no valid stream is available, drop the operation.*/
+        return size;
+    }
+
     remaining = iov_size(iov, 2) - d->send_index;
     nlocal_iov = iov_copy(local_iov, 2, iov, 2, d->send_index, remaining);
     ret = qio_channel_writev(d->ioc, local_iov, nlocal_iov, NULL);

---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261210-fix-segfault-virtio-link-01e3fba7d14b

Best regards,
--  
Chaitanya Dhere <dherechaitanya@gmail.com>


