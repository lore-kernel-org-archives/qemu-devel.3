Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B943606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5Z2VpR7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYn9s-00020o-LP; Wed, 02 Dec 2026 11:26:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcfaracco@gmail.com>)
 id 1xYn9m-00020F-8D
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 11:26:11 -0500
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcfaracco@gmail.com>)
 id 1xYn9k-0003Pw-Op
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 11:26:09 -0500
Received: by mail-vs1-xe30.google.com with SMTP id
 ada2fe7eead31-7d2d1b4a83aso4450207137.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 08:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796228767; x=1796833567; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GmagT3exwahy0mWnfOMrCMFGSjV8yjNrtEVxzFnkVvw=;
 b=d5Z2VpR77tKi+QmNoulRzQ0vxM/zIodnbBMSS0Fwt+F2BM9m62QgiPBfKk65mcnoZq
 YoEXy35KuTeu/JE26FsjiD1yEAuC10MdTFUmyFeHfPTwCfodIskvSbe41HjmabGobG1U
 AVULSQ/0SeoTn365MhSQG7d78A1Ajk887vPXhmgB+Xn04oGyHK1YAMUFjXNmxwdBojD3
 joBnCK3rCdA9RBfH9N4/nTG9bkcP5USdo6II60u3zD3G59B8aeIXJGkjkE6VZcqBSvsK
 Ykd9dPVu++1wauGAP/EfWwBkgbHXgXg75Lr27JBcjmkRvr6BFy4HnEOeHt9mgwdgZcaF
 H17w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796228767; x=1796833567;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GmagT3exwahy0mWnfOMrCMFGSjV8yjNrtEVxzFnkVvw=;
 b=EoQexIclXgD4HGR9JkG91/rpfGvZE3FZB/dM32WX3kpAs8KVAw4GVszodGUEuwo6uY
 pqv6gauZqtWc8J2+k6AxEfQPV0OkRl67WlSOfbO1lY405PuhKXWkU9hZU/dwfRazEZ0a
 Cr1d2C+T9WUnYwCC9WTTxfQLxJyCuACCBITilj7mJbPAUPeXgI1/ifW6PttLQfs8paZh
 EGjo3TxZBKbHmFTVYrMW2Erl8aVP/ed48lJBYsnjME7L6QLRcptnxKdMiRO1vmtbddR4
 8pdC9+xZXTmUQ7W0TzWVVycO8bL3wXDl0S+1QhupVIoLeBacWiH/T2vZsr3hxFMQRIXR
 1Avg==
X-Gm-Message-State: APuU4Z/N6re/tNZFKcOaZUAiZ5h95RUOy9R+QYukMeir1igPZg3oimDq
 lW4Z/DmfNDP6hqko3oR9x6JEGqMx5mJmqwCmS4NlFnEwgABMjHxwdr9GMsi+Ow==
X-Gm-Gg: AZFdTZfhD83IWANHGF9+fVofsUNo8N1cCSkroYhdalsFxuwZAPbiayXR8Yy7iOYD2wq
 asjw9ATPG38+1KYTDEGTRYnOM9qPGprWx5cfrRu7l2BxsDbyUYh07Jr15OH+Jamqjy6Eeg/mAuV
 pVvAKmSW+QNgnavTlJIlBAba2fX0WbQ/omV4BqU1f3OWYncUM7WqFuJsGfPdbHS7T6bTwurhh2m
 uJaiiSl/79iIvTYw+Tgks6FpME+teptBHjTzVogAMvNC9TJji2pE94UG39Ubu2ZWtkfFXtjbFn9
 s2Twyhh6Nmtel/HQvASW4V6eiVSZoZXMo7Ljccu9P2YgRYyMjjzsozUYNiUMstOPmJQ14FK9bDf
 kw8QutcS1VipkibCSxuHQUFRkFLmmyidqCGkFwlP+cPDCopWhtZayZg1Nov9r9YZRB343VPDNxU
 V2Igy0a7FjoFPEWi+kqjYFaF5tOb7U3ZH+NjF+Hi6L33voxMw2SBiPVqUxOLFA5VekEdtEmCtM2
 scCA6gd2pj41kHStDOU0KmjJ8M2YbzQ4RuaJwsiC2IPDVNpmpx2+my2tabXbwhB5DNKuP73DfG2
 yozBiLlDaYFij0vGbQ==
X-Received: by 2002:a67:e115:0:b0:7ce:6474:7216 with SMTP id
 ada2fe7eead31-7d7443257cbmr20442494137.36.1796228767196; 
 Wed, 02 Dec 2026 08:26:07 -0800 (PST)
Received: from [192.168.0.131] ([2804:14c:3b83:954b::d488])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7d6e7fa0467sm42944942137.6.2026.12.02.08.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:26:06 -0800 (PST)
From: Julio Faracco <jcfaracco@gmail.com>
Date: Wed, 02 Dec 2026 13:25:50 -0300
Subject: [PATCH] MAINTAINERS: Add self as reviewer for dmg block device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-dmg-reviewer-addition-v1-1-8681fbf7d3dc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbkpuuC1KYWp5apJuYkpJZAtSha5JmmZxmbmFiZmRuqgTUW1CUmpZ
 ZATY3Ora2FgAuaWoaZwAAAA==
X-Change-ID: 20261202-dmg-reviewer-addition-4f9cf7846275
To: qemu-devel@nongnu.org
Cc: Julio Faracco <jcfaracco@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796228764; l=648;
 i=jcfaracco@gmail.com; s=20261112; h=from:subject:message-id;
 bh=GdOH69V0uSPGN5dygOul2C7g4Oj3XyOE6O03r9wyQWk=;
 b=317jbRbHOaphzJRBb4jmHHabdqZxfbGREHEcVKLI2jPhisDcb0Avr0WBpAOWbMicoDTwqbQwF
 RltB50fVP3pDuVlf+zXvcTT9QZJSQAPbaPwXngP1xmw0JjCaZfOUe80
X-Developer-Key: i=jcfaracco@gmail.com; a=ed25519;
 pk=hAqVCeSg6RtgTRedcz7HIqiICyRcEDanumwIF9bNBHg=
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=jcfaracco@gmail.com; helo=mail-vs1-xe30.google.com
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

Added myself as a reviewer for dmg block device.

Signed-off-by: Julio Faracco <jcfaracco@gmail.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..9ca7e840bf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4491,6 +4491,7 @@ F: block/cloop.c
 
 dmg
 M: Stefan Hajnoczi <stefanha@redhat.com>
+R: Julio Faracco <jcfaracco@gmail.com>
 L: qemu-block@nongnu.org
 S: Supported
 F: block/dmg.c

---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-dmg-reviewer-addition-4f9cf7846275

Best regards,
-- 
Julio Faracco <jcfaracco@gmail.com>


