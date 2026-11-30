Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53CE606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUSxFP2h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXxAj-00044Z-2S; Mon, 30 Nov 2026 03:55:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAO-0003z7-UZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:26 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAM-0001Qu-IW
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:19 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso4936390a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028917; x=1796633717; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dVJLdjNFDG2rLAGaueKnOo8XjfjQzbvqyfVoj0JLPm0=;
 b=bUSxFP2hciswi+SGXyvBaz2Fei+NAPhD+dIEfQwGu7vcwwoLg/LnjRNjNlNL6/haDS
 BAH7/7hLF6L8VDKkKVRDhn9JInrkwydlEXIhloIM0Ud4A8xu/f8/0c3wyZZownx808RP
 oQLFlvFbCCjKyEEoR6hqakjgpiHeHHHBcwwfyYPAMblvV236dOb6wYJDfiR7oi1ZQD9h
 YyDb5KwqPp+qRAVcFIfAC+4svSjl0P0nH/uT/OEN8Vr8sNCnR6vwNeunNEL+5+seIlCe
 DPDwbHLNWi/h26XBiwDV7di3TtDxvLVgEVJ9h1ED3uRh3kIB5wDTWx6AjYjhxfpl5R0F
 38wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028917; x=1796633717;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dVJLdjNFDG2rLAGaueKnOo8XjfjQzbvqyfVoj0JLPm0=;
 b=MPgSTbC2VfGFxknVKTnVs98LMiQPl64VNZ8PCCCcU4b2ukECrWKUmadOhuUPVz83Rs
 odR7/id+2Tmg/hk4ouybbC/wciQsWEOAPBJRFcCkU8Bm0W/gud+U8nvOCQsssT7cRxTP
 OmCk9Qmy+jbK9DVUiSY5MAv44ve4uKt+cS5MEtb2MJnN00/sn8s7h9oOMZCgQBLw4q78
 Bf5/NxInPMvmqBzNavITmsqriINNbOojDVUcAg8jQ/jx8gXL+meAdImb2Rn72wHKbHq+
 1SOP8oT3f+/AXoO7x7IqXzwy6l/xo/F8jeWjG3K3dm4jTM6ojZTADW3xUwrQlO21Xm26
 lyUQ==
X-Gm-Message-State: APuU4Z/CIK9cv4EawqCcMjIJvmt/4XlYbvz2RazX/WJ8+OE0eMOfxsAt
 uS3eGO8qI1FSaV/p4uG/zVEWOrGyFhYPHWkHumNYeIj4rz2Dmmm7UgJP
X-Gm-Gg: AZFdTZcLx+z+y/tcWUx9UdV0CYZWqW6cl7eYmxh6nU6KzoQ8QDRON+bdF8Sh7wjh7Kp
 qIBg0VR4heigp+kBMGoucDOql3+0eAE+YGmXcjHY2AmMO/MieMlNsJ3tn5sCUt8MJDHR/s9w8Pb
 az75DJhYMH/LoMZ/2vqD7GIfEgWwl17Cy6hStd+6XIj07pAOYbJujBJC/D3MC2CLc6WPeDP+ZiF
 Cx5FCISZKfOqMIAV5foIT67Xwh0iwKRPUWE0VUHGsANuROvGtzDM3kqRH36lKaLeUyfqBvjxC+Q
 46r4Pqb+Ubj5ny+zQEUAecGKxxYy5/EHlIlmsBx5RgGbD7ji1Iu5h1qjZ5+Dob5gVlOjpuNjdU4
 zoTQX4G7/kNa+DlI83trqje8vb5DYq5eBPdGK11NPKu8d2hrywMGdBLYqqUVbz0ZW1LW9Lp7XYF
 qGuy8x9/Si/JqHT+Z+YhSpVkTD9JU+ytMy/2Fvraw2OJnXWtfsX9By1G+J3NyZaCgJdNsW26+6o
 efYfu25y0hDlOKGlRFMq3OOMdY0EpxDsjHMy6R29/H73KlaRh9f8ncXy2CWmDIYKPsn8aYNjm+r
 jUVc1gs6Nm5Iw8MvJgmruVEiDNyD4+CrTfG1if9WShmNNYLCP4d5njVMSELq+hIAn6msX65gLLz
 cF3tj0unpM1dj7O8FiAEFyeDzKiJMi8w=
X-Received: by 2002:a17:90b:1a90:b0:3b0:e388:d9da with SMTP id
 98e67ed59e1d1-3b41c92ce29mr30938452a91.29.1796028917038; 
 Mon, 30 Nov 2026 00:55:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b776a14sm23967894a91.2.2026.11.30.00.55.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:55:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:55:05 +0000
Subject: [PATCH 4/4] hw/net/virtio-net: Use g_new()/g_new0() instead of
 g_malloc()/g_malloc0()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-hw-net-g-new-v1-4-8dfb4ed69875@gmail.com>
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Jiri Pirko <jiri@resnulli.us>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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

Replace g_malloc0(sizeof(*info)) and g_malloc(sizeof(*chain)) with typed
g_new0() and g_new() allocations.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/virtio-net.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/net/virtio-net.c b/hw/net/virtio-net.c
index 36edb76..b36d581 100644
--- a/hw/net/virtio-net.c
+++ b/hw/net/virtio-net.c
@@ -516,7 +516,7 @@ static RxFilterInfo *virtio_net_query_rxfilter(NetClientState *nc)
     strList *str_list;
     int i;
 
-    info = g_malloc0(sizeof(*info));
+    info = g_new0(RxFilterInfo, 1);
     info->name = g_strdup(nc->name);
     info->promiscuous = n->promisc;
 
@@ -2662,7 +2662,7 @@ static VirtioNetRscChain *virtio_net_rsc_lookup_chain(VirtIONet *n,
         }
     }
 
-    chain = g_malloc(sizeof(*chain));
+    chain = g_new(VirtioNetRscChain, 1);
     chain->n = n;
     chain->proto = proto;
     if (proto == (uint16_t)ETH_P_IP) {

-- 
2.53.0


