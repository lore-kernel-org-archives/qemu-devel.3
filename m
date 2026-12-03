Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AC9606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=IUCKO2JO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ6Fq-0007Su-4p; Thu, 03 Dec 2026 07:49:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xZ6Fn-0007RA-S7
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:49:40 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xZ6Fk-000401-P3
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:49:39 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso135997735e9.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 04:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1796302175; x=1796906975; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MqpTK5KpddXQWIxBCb7/fZSXsjzKlMG3VIWeehPxZNQ=;
 b=IUCKO2JO3lC8xqnF66OQMh1IzO2MIQmhCKixO6nuG/s0B0ZXFxsqG1PqZrSwyUOQTe
 WD2b9DzysHQpQ/y03vqbn/LY35DzPvLlvBWIukllHZAeCMK0hxXB10GWnbrdSvQMHRbJ
 nocCVjlqg4fSj1BtukpYh4PJT244QwcFpF7BNDNibBFwyeh8IH4R5UzzE61eHtJ26bqp
 OWJE0Z7m4eXjzdPeMDjJrOkwdgZST+QwNfn7QLnO8E7mhpbxjbgVKLwW2YInmihyUa2H
 j11RxEOIq//iWizv+XC3VoEU3Uq8WDIsixAtGOzOJLHfUIaidxTh0zLzAt1xvtXlFu86
 tRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796302175; x=1796906975;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MqpTK5KpddXQWIxBCb7/fZSXsjzKlMG3VIWeehPxZNQ=;
 b=FrCWPYOnQ81ljqZSFIeH3germ5CN39UoYh0fDI3aBvZzsEdxI18TKLO5en3LYeqvy9
 XoQhvIckX7bhJAcWrCO5NqJmhIhbktSAOtaopIF/itpQsEYplCCTAjrAKtUyGYvk6Fae
 6yqNKJn39JWXQoH/hHTegDFEPIfGhmF6ibmfxZKxN71ZHxeKSQ+/PfunxX7GKAoZdJEY
 Knsu4mvLx+l9kBbIHT49rhsCTc9SxHJz3P0vdB9ghwbZBYRa95jCSts6ypB+F5ffl2Xz
 eSO/XFb23dJU7N3Y13btJGKcFB9eAcrV9bneX5H4TboBP8Y2+94nB/ydaEY2RQzVe00g
 dJSw==
X-Gm-Message-State: APuU4Z/AATe7F2bgLm1rwAaCLMelF6EhXlrM+SWvUbYzxr1lEGKGKGaQ
 Mu2e4MOPQOtq8p4aEfITYRkHM8I1EnCCUxqSws4/9FyKHffh8HZc43vZdYxOSQi0c4fmovjBIsa
 me9JY
X-Gm-Gg: AZFdTZdZ8dPGRoU4lGlnmpA1hC2sA1AAFuGDs6xcszH1W065IcXwae9nsf4Jgj6kR28
 2ZjpltC0/9MisUtLJ9ti1GSXrTJbM78AthwFB9kPdUrcR+IjvptbqELhPv3qSZ3lIGA0glQqgx0
 osYLsiy9x4arWyh+ke1Fwg2Dku6qVUv6CZ349xyVuzRBysR7RP98g8Ul1FR3I688nse9r8UUsKo
 iIfka1gSu6Gbda2ibY3+VdlRDUKxuKLdN/STb5esRJlmN4e54AUn/ao79Qo3QU6oXesQxpwG+w7
 G/vz3SC/EYCY7Qm8YEVduJUg7DKJtb6d1C21mDKIo79E1BmAWba/WrONlDmWS96SgZMwp82ITJc
 7of8WyvsC17UfZLE0LbW3syf9wCdlYkjbAqGwL1CXMuelbawa72s250udokar9PFmRCrZRQ1D/7
 u5a12YM7jtIyu8310sDJUXgmrfH/6wwUi1bpRbS2nuMGi/2YnS+tw1kKQ6a/6ZTeTQVv9sNSGEZ
 5ZYXd7+RNXgk8kB1Wabf2g3ya2Zi3fMj4fQ/7xoB+IWKH1A4ghWeOz+yzUIZMiLsR3J+Cn6AnWg
 Oa4uxTbXmg/z/srs+jXvh1rBg1I=
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id
 5b1f17b1804b1-4bb88812b1cmr844223235e9.24.1796302175105; 
 Thu, 03 Dec 2026 04:49:35 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:1546:7287:1411:1d02])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm74386935e9.10.2026.12.03.04.49.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:49:34 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, "Denis V. Lunev" <den@openvz.org>,
 John Snow <jsnow@redhat.com>, Thomas Huth <thuth@redhat.com>
Subject: [PATCH 1/2] hw/ide/atapi: fix division by zero in cd_read_sector
 after migration
Date: Thu,  3 Dec 2026 13:49:30 +0100
Message-ID: <20261203124931.3371149-2-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203124931.3371149-1-den@openvz.org>
References: <20261203124931.3371149-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=den@openvz.org; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Denis V. Lunev <den@openvz.org>

cd_read_sector() divides by cd_sector_size before checking it. After
migration cd_sector_size is 0, so QEMU dies with SIGFPE. Divide after
the check.

Fixes: 12289dc700d9 ("hw/ide/atapi: read the whole elementary transfer asynchronously")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5087
Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: John Snow <jsnow@redhat.com>
Cc: Thomas Huth <thuth@redhat.com>
---
 hw/ide/atapi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/ide/atapi.c b/hw/ide/atapi.c
index aec20f968d..0c4f0f22c8 100644
--- a/hw/ide/atapi.c
+++ b/hw/ide/atapi.c
@@ -144,13 +144,15 @@ static int cd_read_sector(IDEState *s)
 {
     int et = s->elementary_transfer_size;
     int skip = s->io_buffer_index;
-    int nsec = DIV_ROUND_UP(skip + et, s->cd_sector_size);
+    int nsec;
 
     if (s->cd_sector_size != 2048 && s->cd_sector_size != 2352) {
         block_acct_invalid(blk_get_stats(s->blk), BLOCK_ACCT_READ);
         return -EINVAL;
     }
 
+    nsec = DIV_ROUND_UP(skip + et, s->cd_sector_size);
+
     /* a burst is bounded by the byte count limit, so it fits io_buffer */
     assert(nsec * s->cd_sector_size <= s->io_buffer_total_len);
 
-- 
2.55.0


