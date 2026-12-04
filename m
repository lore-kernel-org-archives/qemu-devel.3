Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846CF606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2u0etBp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLiE-0006uq-Um; Fri, 04 Dec 2026 00:20:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLiB-0006q5-V7
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:20:00 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi8-0006r1-CD
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:59 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso5745325ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361583; x=1796966383; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bD2RS50auUAwGNVN42h3+QiDcOfHyUD4MTYdKf1nmUI=;
 b=l2u0etBperLIfjjQGu5N2ZGrqJ8scdQ6fqGFROK58NiAPvnpVB+W47ugUPeZnCk9XP
 9yUo3wH+kuS1UGrDPi+hPgsFbzsDvbUWX0rbkYY5gsj4360+SfY0I9qDzppKAzDx+iII
 lsXtO2u4MhAkU8XDgMkQQYKVGpAkIZ8Qr+S1gN+cVs+yT0YiyaMehiBfHbydME/kob2p
 CxXz3XVlIG14K42JEFKgpusjaQXTLvz/6G3WUuJYcypZjZu9S+mxJdD3FF8WXXdFp5X5
 xpa+liDWtQaTBDXgA0ZnY2p1/CA95Yclh1gmjlRf+7FMzNvQUoyWx6NtlnlaElNAvjzE
 fCvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361583; x=1796966383;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bD2RS50auUAwGNVN42h3+QiDcOfHyUD4MTYdKf1nmUI=;
 b=1wv6pT/FTjHCHwz/itqKFdmzxqQXOsE39A10lbEGuYnQlvJRKmdED3RTZ/iIem+POR
 H/vBZLGMpZU2mqeJeuzyCc3L+e+PQOOe4mMm4boEyixKk32drldOxXF03UdP7XqOhvs5
 m6mUoi54jKe9/mkO3hvlbA/mV6NyGAV/USplP9v/mQHvsGmEbdnjHpflWDxJOxVYj45z
 qOa37B22VufXKiPbNokr/oj+biVBnp7nwCCFW1v8NE60mYPIUFldTISQrwVuXI6qx4PM
 OTLz6dgNYuTK/7QohBWQwmTLsB5LxKKRjwr0GAW9k1KkcvwLfwT2XoZncnmxeMIk09g4
 ws4w==
X-Gm-Message-State: APuU4Z+/xq5dXaAGY37RpBUJBcMk/V9rcX6aUF/nbhb7flBWkpFlW1ap
 TCi+/U55opCDpI60QLmp325EvRIkOlJFBPYzUah7xUbmCaLA+gjjrQVH
X-Gm-Gg: AZFdTZcMfXrKRwlB/xcv9P7q+JODbAtFrKaxm7ULzkQWhHxgYNB8HKXlsBNTsGweQE/
 mRgqpqeZRJPxt8gyhKy/cRrf+2uU6cA7FPv+U78Ho9+MFGdFsRsRK2WF156yLjd3Org+EN2Mwx4
 +37Jzzy7c/drA1+jeopsd0N2DTRxIovwa+wwPFIRIUZ1AGdjcRHZ0X+KsAiHxjbksdnsbatZnoa
 4BmyQEZfJ1uFZhx4d4gZeoWiFkdLoUXOueUB8AuYXJEMY6G80CY5Ud5qSGcAoHK7U7zPSrYNssQ
 eMwIvtHhn3a5OCOpt6husbEpbtB8JJYJ/pzQnMZcBbOFFZVCub3TY/HDwthg2cyxKxk6MShB/HT
 AqB8TVubybvi5m7opQjLc1C4qXR07R3fdrR4IIoW+3UHtTD2HDZxoGoZMhnHxLkpkGLJ9jJeqfV
 U9I1djtumo1dHHGtcQ6MQXUO2EIsTs6UBcv/iY6uIBk8p3tq/cAt6qxa6HZS95rr1B3+9oclcq1
 Ir3u+3FbbcEoAsPHC6fxs2vyoQw8Pxx1Tiyc4aNKE1h4v6+kfw7P9bH+hYTrv3Ive6KEgmcGGIM
 n5ik6CFJxvNW0oLa82kSH3ah/0tr5mRyh9gSGuXehDYlHLIwvjiUukaIzeAqpEQju3xlLOXmk46
 EppmRhIRkJJvySOcfEEfG/+I5Ayks4vQ=
X-Received: by 2002:a17:902:c943:b0:2ef:df75:337b with SMTP id
 d9443c01a7336-2f1ba200043mr8440155ad.48.1796361583099; 
 Thu, 03 Dec 2026 21:19:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:40 +0000
Subject: [PATCH 7/8] hw/misc/allwinner-sid: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-7-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-sid.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-sid.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-sid.c b/hw/misc/allwinner-sid.c
index b5f827d4bd..8cb2f03cc2 100644
--- a/hw/misc/allwinner-sid.c
+++ b/hw/misc/allwinner-sid.c
@@ -107,9 +107,9 @@ static const MemoryRegionOps allwinner_sid_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_sid_reset(DeviceState *dev)
+static void allwinner_sid_hold_reset(Object *obj, ResetType type)
 {
-    AwSidState *s = AW_SID(dev);
+    AwSidState *s = AW_SID(obj);
 
     /* Set default values for registers */
     s->control = 0;
@@ -146,8 +146,9 @@ static const VMStateDescription allwinner_sid_vmstate = {
 static void allwinner_sid_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sid_reset);
+    rc->phases.hold = allwinner_sid_hold_reset;
     dc->vmsd = &allwinner_sid_vmstate;
     device_class_set_props(dc, allwinner_sid_properties);
 }

-- 
2.53.0


