Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F2F606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=abLejjPJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBON-0001kQ-Nv; Mon, 30 Nov 2026 19:06:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMW-0000Vy-Mv
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:49 -0500
Received: from ci-2006b-snip6-11.eps.apple.com ([2a01:b747:3005:201::17]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMS-0001wt-JN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:47 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 6F70218004E8; Tue, 01 Dec 2026 00:04:41 +0000 (UTC)
X-ICL-RepId: 01a22eea-fb04-7766-b4c3-cb6cd02e9148
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083483; x=1827619483;
 bh=ebUVgpBBadAFuiJloleElQ8q3D1bsHJ232ZJk4f7GWc=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=abLejjPJQEC156/DdLejxbJTe+YiOQVKTV728u2TT7DBIsmo8VQJ0BXnB0c4G1DcYwxErwQ+7BDMqLu+u+nv+c9ZX2j68vtTa0Wch9sxwsphy9tF1HkUnOJQligAuKNbmjoUNuuIyOxonzjCuCOoMmZFoxzTfpYcy3ebKdDk1nQvkxTrHwzPmaBDiJut/PvxMobuY49hZgPybIwW4CB2FN6q+dZQ5TBhXUh0T+uhsZsynoZERtNy3C6BGsGs5w3P/gynnx/rgmKXrdsavRDH1wdD2vOBgbjtVnmPJGsYz6mr4vA5N3i7d6Rq1Y4hqbbLpdiwkC5yxHHggo3MthKXCA==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 B03371800337; Tue, 01 Dec 2026 00:04:39 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 09/11] target/arm: translate-a64: set BTYPE for an always
 taken B.cond
Date: Tue,  1 Dec 2026 01:04:24 +0100
Message-ID: <20261201000426.84449-10-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: cPsL8KoNGCU291zH0spqF3cLuTUwZ4KQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX1OCdDmGY6rv3
 nxGGDVMp8c4gzQy/shne7X8YspzIYiS5T/Z9kFMIrm76wO6MTPzqTJf3XfLeCdfLDimpsJ9NPsp
 lv6ZWp1TJcjw9eEDyoo5/IMUhPYeKpoZX5PrB/4R4tUCVLLrw0Nkx2YmQais5WFhOcRoACasjUY
 CoY3By4ZabSHFHwSTSPXbcnkEVSTshfwWyAVl6x3fCOUIPwng9K3w1TpBxj0scIgIjClWQ7S9Hb
 c4gaOc1M8Os4xRjlJVoS7CXjhqcgubjYRLMzXG/+vJwQOdw816tePh3U8/BJwv3ixi7NU8hLsi6
 ZAWgX9gVD7db6FMbQvds95T0lUFGVJAcvXI4dze0XqsmB2p2Jrp56N5CtNSjfY=
X-Authority-Info-Out: v=2.4 cv=WfOZ+EhX c=1 sm=1 tr=0 ts=6b0e0f1a
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=MUMyTuqJ5fOr1Nv7BSmb:22 a=KKAkSRfTAAAA:8
 a=FpvEufFScB-ilxPYuIsA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: cPsL8KoNGCU291zH0spqF3cLuTUwZ4KQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfXzoCGEuIskfVP
 M8BSodDOSuAgEiE650BABvqjJYCyYohPj4QWyeF/EsfeTCninrOmotjssxM1uE+hG52S8UnaytA
 JntCD6uYt7yAZvt15F/7iSBPhSr2T5c=
X-JNJ: AAAAAAABvxhmonGBHDpQz7pPchkRzACHCSE+Ytppzfu0OXDjiKlklb8VQ8bLZGdTiAo+sb
 VVIfsLFSPXHTVGl9Ol5JoyjTagT5WTrX/wp0qsonifQcoSEsmjd4XUFl5SmaCISuF+gqCV
 0Y4L33V3RGsjL+RinDBUl8YLBJlaTsDu0CxUIKWq/RN6kdt+Cm1T8xPnaDPFnHAudrBJvr
 GwjjS/98um/E3omEpALKhRjIWmi4RNq6WgA2cI6Y+930Gij3mlag+jBTiBJ96Czmbkbj+2
 iPL1vtn/yTtvEDGG9HagtgbdfrHQKlcb4BYQtob1f/+qKDI0ygQ8md4fHXvYOoKjeYFQjO
 JvnfYcICszhiMKgeAPyd+j/b7TU3borkAhNE6Pz5AZRYtix/HbiX0PjAaEAAx/QV11Cjdb
 hpZbsKzpGHiEpuw53ErmowYfQbqWlSg3yCmuBHLUeVxcn8H2qUQMH7qKdnF0Qs8zIWM+dm
 gXUAKunUimJ4V7hrPCu1jaMwPh+jjElRZdngl+zCawP/IeiAQ9/gA//Dz5dww2itqN/EWq
 mbMSC/e0BEhJfKfbSb6VhGO6ySIhlLx7h5L8dXGpY4g0uNYZWaz/Y2DVov8q089TmaIAVZ
 ZeEa6wjQYFNpsJxw0wTyxIJVLy6yYedZJPdFxRdTUwPOeWmdbf1xGo7BcPzxxPdX8FdNZ6
 CBj5ZcrXKdkyEDXMrXkVP0DnKvHVfSPoQE018ztb2Bqg+iNTpQeXWIp0i76euiDiGcsDp3
 CD1VYMrknl/ilH8RXo4lhDyZWs75MJq9/jdqHoXGcxZdfGES2T018dQWv7nbb/37esU9rT
 jWSxUBVymsCM96yjND3PvDiS4w==
Received-SPF: pass client-ip=2a01:b747:3005:201::17;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index b02a537dd3..d9c0ae489d 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1931,6 +1931,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
         return gen_cbranch(s, &c, a->imm);
     }
     /* 0xe and 0xf are both "always" conditions */
+    set_btype_for_cond_taken(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


