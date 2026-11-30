Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAC4606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIv0W1aI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXxAj-00044f-9e; Mon, 30 Nov 2026 03:55:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAN-0003z4-BU
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:25 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAL-0001Mt-Om
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:19 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso882190a91.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028916; x=1796633716; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RkXFF8bxWRZ16sfmxdjcK2VD5oWm8Mr9aCpOAAFDgAs=;
 b=GIv0W1aI4PYbWJkBsUvpHgeyeF4VLofZTNTKUobmEOXP+jgqtiUaxi5cFW6wYITs36
 6mLLDdlFSLy2i26Vr7c6RPztyoG5RswTIXZf7Kr8Kq+fqa1n9M0zBaeB/h5zh2FdME9C
 KHkQwe0D2l2PeTePTG4FrIi2vAG+ONmVep3qINQsU7nfyxQRpMERbZ09BPnq7G456EjM
 QgDk6gk9bZ7AYo0Fn1b1Y2HD/96BB5uFlfze2UjxQkOTmnyLD5/T8r5CPcTI7YAkGayU
 tDTg0PtMM7JcBROHGdjB0ggmCq9B4VwuEAsfPshr2lBvDLTkJJaNoi5OIGxpc+5y6h0+
 P6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028916; x=1796633716;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RkXFF8bxWRZ16sfmxdjcK2VD5oWm8Mr9aCpOAAFDgAs=;
 b=QDVP2nOc2KBHN0+IiX918Trp6ke18XmLqBlaTwgI3I3WfRjtX6NXa7MZCbPhPkaOWe
 gNPbFqRv73DMFNwGVygjFJMDtsbVnHDweMb/YewmG7N3nykx1D1B+LwHyokUayV3LRel
 4FsM3eLI5EGNQ+zmE4Fa7thGkSzqjO7PC8wOtFziT1ao2SaCL7LFMjT4/SME1dV+FD3B
 EF7BXP6BcStnj5LZNmBgVPS2bVURGgUInJhq97skSWzaNuojN7zW1COnjgS1UZ8q6kjf
 GTjyint9CwoqD7qaFeEZf+HuzKfVstaExvzbjXs04zepAuMHi+10x7fxNp6gPPzu3jID
 EUsQ==
X-Gm-Message-State: APuU4Z9DWCJftX5/O9JLJjAJBSCqHnsH7bBy0IPGMm+GX6167KRPY27J
 2Shr9Z3EkvduRjcTf7pQkDwY0D2tqkmB/k0x4TKRqn+12pzpbQ3actzG
X-Gm-Gg: AZFdTZfYBFFsBPk7YkJaOK5twE8O4j588WUzZxMetaxaF3IwmbiGyaBijNiGGfponSb
 KooGOFkbH99hpvfH21zOwlOMhoF2WPSHNKVxDQAqh6vURBfnrsfucPEkMSeqkp026LIXGnKjogi
 ff5vyU9UX7olZ5PuIsPuxu4GwCxlaCHYuqp3gW9rFbjcar8FNTv8FVQIhPF8erqZefiwLPzSsP9
 ZszUT70aoLiaGaz9Mc7Y5ZwI3T4LzclyWIDztmn0zZYZ2rYEVraOmulbaZZjkR4bYPUuFmUBGNu
 v5XIH8xjXVTtqegT0YI3vf5K9MZCXQ9vazEzRCi3OP9vwPYHErK5f8Ijg46KNGAXACRkK6jUu8F
 EoLXRtmQpZtLzJnOvItRpGk7+K4bMpqEG7scLl/3ZvwLPkd8EEIRUnM5cqLioIiTdxzX5uysYJv
 hk/290RHcpexeLC7+nm1crS8E2MJOwzXrvRChMO9l6AV+WSp8qURTGhpdiuDQqmaNhq4pYjqsJO
 yILOPvJ1oxnaDQPpv8HjbBGr73HHrlFr1C4mMs/13aFt3BZ3nB2Ngv8LjRLfREZHcfveav/4p12
 EToIQf1f1GUpwMC3VIbMI/Wkfs/K0XBxhpQoYvX7Di69eGm330M8TZvpvEbp1pB6ZcBL6w0MdTD
 ALKUp0j3qDmg6N1vPBFrXtWUBJvx0s8M=
X-Received: by 2002:a17:90b:5109:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b41c956568mr32110701a91.50.1796028916240; 
 Mon, 30 Nov 2026 00:55:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b776a14sm23967894a91.2.2026.11.30.00.55.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:55:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:55:04 +0000
Subject: [PATCH 3/4] hw/net/rocker/rocker_of_dpa: Use g_new0() instead of
 g_malloc0()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-hw-net-g-new-v1-3-8dfb4ed69875@gmail.com>
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Jiri Pirko <jiri@resnulli.us>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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

Replace g_malloc0(sizeof(*ptr)) calls with typed g_new0() allocations.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/rocker/rocker_of_dpa.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/hw/net/rocker/rocker_of_dpa.c b/hw/net/rocker/rocker_of_dpa.c
index 3d6f55b..8442f96 100644
--- a/hw/net/rocker/rocker_of_dpa.c
+++ b/hw/net/rocker/rocker_of_dpa.c
@@ -2300,10 +2300,10 @@ static void of_dpa_flow_fill(void *cookie, void *value, void *user_data)
         return;
     }
 
-    nflow = g_malloc0(sizeof(*nflow));
-    nkey = nflow->key = g_malloc0(sizeof(*nkey));
-    nmask = nflow->mask = g_malloc0(sizeof(*nmask));
-    naction = nflow->action = g_malloc0(sizeof(*naction));
+    nflow = g_new0(RockerOfDpaFlow, 1);
+    nkey = nflow->key = g_new0(RockerOfDpaFlowKey, 1);
+    nmask = nflow->mask = g_new0(RockerOfDpaFlowMask, 1);
+    naction = nflow->action = g_new0(RockerOfDpaFlowAction, 1);
 
     nflow->cookie = flow->cookie;
     nflow->hits = flow->stats.hits;
@@ -2463,7 +2463,7 @@ static void of_dpa_group_fill(void *key, void *value, void *user_data)
         return;
     }
 
-    ngroup = g_malloc0(sizeof(*ngroup));
+    ngroup = g_new0(RockerOfDpaGroup, 1);
 
     ngroup->id = group->id;
 

-- 
2.53.0


