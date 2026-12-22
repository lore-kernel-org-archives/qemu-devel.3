Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7E4606A69A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5MdULjw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9R-0004jb-5B; Mon, 21 Dec 2026 19:54:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8t-0004f9-Oc
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:21 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8s-0000rB-7f
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:15 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so131759b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900852; x=1798505652; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XT72m49b+LY9J9boJAdkmDRCpSDr47fFrJGPBrB7SnM=;
 b=Y5MdULjwQXJ/JSaJZaazj21d5gYenr91lyUppALnc7TBA/oT3wDiiqNqy2VtOWSZ0Y
 533jpURI0WlTYDsBFawDhFzP7B0r6hEy2ZfhKpe9d6cyQiSBYvFbJbLPvyvXXAQwtHva
 DpAJoCVYC9J7+4EJdRooy6yjjUwlqCaVSevGgYP+kDN4/Gz8X+36iyP2LIHKPXAW4xDr
 7a5XD0H7Plh6xylwjbWntBp4u8Z+cJk1mnf3/MjxxP/h5WEN650rTePFIqKmzxoTVLRU
 En1OephM+eSoGdcN6U4SKvjOeM9BpcGCsasKorBwIzY43XABmKedEWLC7/jBzOt49TEt
 40ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900852; x=1798505652;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XT72m49b+LY9J9boJAdkmDRCpSDr47fFrJGPBrB7SnM=;
 b=rabPTjWZfQXglLKIWOxx5rFlRNfrCpoSjH8TgkxOwGAId1R4n1J73zTUVU6t5ru4Ea
 +rT7LC3W7RTpmohw8ZULxAB2dNDi0dKoqZUpYlSIBWD6w/cWdkisN7LK+wONJDQmcRGB
 0qQh42ouspExWfLrYLpZXwV/Vpox9uiJNGYaotd/RNHo6yRTLoECV6Zk9yhNWLahcWgq
 mM7XVSn1iBgaBarw8J3grmf86JK9nyoHK8y4x0HgEf/g443j243Xl2HQD9hvK4S1xC8s
 iVrFA71pgTBA69CLkcqvrTVTzxe33BF87NrdbBChVvExKw9E4o+h2oXw/iGZrK1jgFcd
 DYFg==
X-Gm-Message-State: AB4q+uGo5pXandtXn3nP7A8OGR4KyGJVnEATsvo83SgW/5RGKwt5FKiv
 pwZyjIxGrAKKt5jFhj9KnB84i1q0GMx0BZ8Ka1PiYCokvMY10vE9ND2ZigIvxxpV
X-Gm-Gg: AZFdTZcNOcJwIMbTpYezo6zfp+zpZW9dMsQ4trH68ub9hJA2kG7pSJwsxasBUUjhiWY
 aqOlZppXqKsyWWsDOwMKB6ybF/+cIs/mHVV7PxfqoHnQxag0FHp3s5gpNLipgHJ97I34eruahzR
 f59w8WdpkWi0xhXDAJDQUJtwHnftCaU6EHvECG6w39BOUogWOxlYTUXWS+hFp3ItG4a6St53j18
 tzEXTIgFZRUrHBlVO9Ig/loANlgUPK0vuCNot+AFXR/QBJIggcIfYfNLA/nocVR5tPdo76w2mjE
 VeLO38zqEHQfW6kiqT/DpI/dCy5jPrQlfUh9bNr+KT7prxAdJ8Iddm1pb+l7swodjcRpe4RPx1x
 k5FW4nQGDilyWQjpqfiRQyF2Ci/xTc+NAhbmUO19s9PENGj8KICEm92HyD7kf10dINxtown6MDu
 3b8HlZXJwOcXYOA383zzfH43c1n2Yvn1KQqiTvaDl7pAI/04+eEy4R20EOiBBasue5NY7lqlPdE
 xLmMT8h3s6Jwgc0dtws/QYDJG9LglvZdXYOKnVNs1y+fgiD3qSgXyvMVghV71npiKCaHYsu+C7h
 0LyCuO/fu8T3kCj1NvCTayM3RUy3xwNvJIl98UQ2IWequ5AbbvoroKfEG6xzyNG5FV9r
X-Received: by 2002:a05:6a00:1797:b0:8e0:bb65:66fc with SMTP id
 d2e1a72fcca58-8f274c071e8mr329480b3a.4.1797900851567; 
 Mon, 21 Dec 2026 16:54:11 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:11 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Wang Yechao <wang.yechao255@zte.com.cn>,
 Alistair Francis <alistair.francis@wdc.com>,
 Nutty Liu <nutty.liu@hotmail.com>
Subject: [PULL 13/91] target/riscv: Fix incorrect MMU_USER_IDX value
Date: Tue, 22 Dec 2026 10:50:04 +1000
Message-ID: <20261222005122.284896-14-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

From: Wang Yechao <wang.yechao255@zte.com.cn>

MMU_USER_IDX is defined as 3, but the RISC-V user-mode MMU index
is MMUIdx_U, which is 0. This macro is used by the generic
cpu_mmu_index() for CONFIG_USER_ONLY builds and must match
riscv_env_mmu_index(), so fix the value to 0.

Fixes: dc5bd18fa572 ("RISC-V CPU Core Definition")
Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Message-ID: <20261027023729.680646-1-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 59de6129a812..10029d6e7092 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -183,7 +183,7 @@ extern RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[];
 
 #define RISCV_IMPLIED_EXTS_RULE_END -1
 
-#define MMU_USER_IDX 3
+#define MMU_USER_IDX 0   /* MMUIdx_U */
 
 #if !defined(CONFIG_USER_ONLY)
 #include "tcg/pmp.h"
-- 
2.56.1


