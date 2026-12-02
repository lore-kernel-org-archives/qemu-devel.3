Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26A7606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1M5fYEK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYZXM-0004Wh-My; Tue, 01 Dec 2026 20:53:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYZXG-0004W6-Fi
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 20:53:30 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYZXC-0005Ea-P8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 20:53:29 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38692f62b22so1742207eec.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 17:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796176405; x=1796781205; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=m/882veNXQXDMywSr3E0wNgJhprpQj8CkJrddZTPmNY=;
 b=z1M5fYEKAy3TGjQQsbKC9AoPInsLGarb1Xuk6X4LMofLAnT2DMJvS7m7CnqsFaTzSj
 PPiPY+2oYr/nQzCDLXsV4fnDHEXbU1JVxgroMImLuBq0cPM3YicmxO7V+MG5u9WSpvH9
 NE7l09LI11wSKkU1RiYtzQLfLUp6sDI27f+PsRZXXFMwPHgzMUnVO7NVr39jFiOGyRS6
 6oA4uhW5wbUCxAlN1aIGostQDcG7JzdR7A9tfE/0rFeJQvK8gUpDUWZ+Jt8qLF4uM95Q
 H5Ul7xMAimXmlxq245fSMz7Y0X2mx9R5IqM7det0qWftoKwLcp4hidXuJuY9Bwr0ZkWq
 AT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796176405; x=1796781205;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m/882veNXQXDMywSr3E0wNgJhprpQj8CkJrddZTPmNY=;
 b=cFVw7pIvaWa8XnjZAgl56rhGAwESFKi1bjW4u0ChqKbKUAIpwODehK8zQw86pvPOZc
 mZu62Hq/7eMR8Y3nHQHrsq5TA0xgM1pOo9MurZi3i+k7l7KsSdCSRWD0O7lUQf96texs
 Tsh2LG7WMT+Yv7u3xapvWrjVScd8n3p9mlSmgYsShRwMv4/IPN0wJQQ+K2rgbcGL1gah
 kJb6bzEswBx3LMlvf7/yJaAZp406vLC3xwye6LyMCLWiGs92baKaRBMpSPwpBhYGTSaW
 DjSZx7j77pjDEZXSvnLyv5334FerMCxTsmitbgINE+8vuos7ctIzOH3y+4DHLbbAv15R
 fSDw==
X-Forwarded-Encrypted: i=1;
 AL+hErFy0cyUXVaVhIvNMQDobD1dcHS1CJf+Kv9wJJuwC5prXWBRYrdPEldK0zVRP45/jfgLIUS9ORvHZhs4@nongnu.org
X-Gm-Message-State: APuU4Z+JOX7kyGf4EdVXBdUTg3Rrouj/g1/GfaFJFWySIrijkNN8qPSu
 YepzLc5S71mu9ZJCr1CFljXFt1IzE8qpYrLAusaA7JiNj/EgghkoyL4Z
X-Gm-Gg: AZFdTZd4C26k1ZCGLblkLw5a4AJK35fMQwzQtFE5RxmySF3MHtQsmA7AT5TyHKD5Q76
 t/KWdOEeko0qVaojs1oBbZ46lm4OQnv8aKo6NbXA45AQ2zcC0rcyLcIInc1xn6SMZdYBC7VDyJn
 lAc3YkxJwIaLgToRPUBlBnRuKyiRqSHEQ0W2CZG/3V+a32pN+x8WU819EjZd7zfPL+1ZurKxFI+
 crClm12W8gMxsyLY1J2enM5HY0XH2semMuJbqiBtFD5xhE5vfoYDhtyz/gXeRjPrCmZwIpWfnab
 zDLXuPGwYx2Mqae4ln7MS+H5QvW33LDBmNIfYcJSyrApwNWID7XILiE2F4bnJdZSPgxRgaSzdOg
 /iRKxsTMMTXgp/EDUql9QNrubP8kKIIPSuDK24qo2kxNfKiiXj11d6n2GSGFNH5m+56U1BMFvQi
 gJxbpvklFfHNVy25ulkFx0VpPOGNDeKATAgJ3jF1DSSpxvF4U1dvqlGf8aTbTxPf8+8WssoEGGG
 2AdrrCxm7j6ns/Tka8oICFFPlDyuXLB/t1RRRfpTdDdsgKXue/zHV8B6stECKP9JKJiCUPbTHqp
 p48oOfrOprA5Ip4ZyZ/eXG48uDg6p3Muqe6B7Nbzdckt12HDO+JTR3yxHNVVgppjXpNGqeqH+wJ
 dzA==
X-Received: by 2002:a05:7300:7a21:b0:384:b001:4350 with SMTP id
 5a478bee46e88-3856f04b191mr44209550eec.24.1796176405166; 
 Tue, 01 Dec 2026 17:53:25 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386d605c894sm53875797eec.2.2026.12.01.17.53.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 17:53:24 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: alistair@alistair23.me
Cc: kwolf@redhat.com, hreitz@redhat.com, qemu-block@nongnu.org,
 qemu-devel@nongnu.org, daoen.zeng@gmail.com
Subject: [PATCH] hw/block/m25p80: Add Winbond W25Q128 flash
Date: Tue,  1 Dec 2026 20:52:40 -0500
Message-ID: <20261202015240.1330067-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Winbond W25Q128 has a JEDEC ID of 0xef4018 and a capacity
of 16 MiB, organized into 256 blocks of 64 KiB each.

Add the device entry with support for 4 KiB and 32 KiB erase
operations. The existing model handles 64 KiB block erase.

Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 hw/block/m25p80.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 92e67fdc5e..2f13e492c2 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -358,6 +358,7 @@ static const FlashPartInfo known_devices[] = {
       .sfdp_read = m25p80_sfdp_w25q33pw },
     { INFO("w25x64",      0xef3017,      0,  64 << 10, 128, ER_4K) },
     { INFO("w25q64",      0xef4017,      0,  64 << 10, 128, ER_4K) },
+    { INFO("w25q128",     0xef4018,      0,  64 << 10, 256, ER_4K | ER_32K) },
     { INFO("w25q80",      0xef5014,      0,  64 << 10,  16, ER_4K) },
     { INFO("w25q80bl",    0xef4014,      0,  64 << 10,  16, ER_4K),
       .sfdp_read = m25p80_sfdp_w25q80bl },
-- 
2.47.3


