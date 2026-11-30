Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F0F606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/AS/1dP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXxAi-00043g-8W; Mon, 30 Nov 2026 03:55:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAL-0003yJ-3B
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:18 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAJ-00018H-CF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:16 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b40d23e1adso6654255a91.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028913; x=1796633713; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ix6DMV9VNdMeIuMV5Qh8C5OpjDjEHTJVDbtjV26t980=;
 b=R/AS/1dPlI/oHzDH+GnMb/fVY6miXBPHw3qjWGMbcGOcEexXZQeqgaDQheLObAuzHE
 8ty6LJSJWEEV+KEeMpEih49Hcf6VAHe8wFq6qnVXLfdGyuyaTVc/dL6TXpBcjD1Xljaw
 AejhQAenOFlYeMVYktAARhC+z9WFxOKPtyTosrufwJLe5k4hOG27MTFdRKEC1HSHW2xf
 ajhx9pbSWhUzL1tq4XgFP6D8dJsvuJv3HdWoXUQJYNPziF+SIctw09oy8ycTvzM5TBWN
 EIaUr4EbfMTzbUR1tylWGnpt5Udl+7WVw53CglaEaxzHLj2Za6UfGFfFodAsctg1zGNx
 8RFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028913; x=1796633713;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ix6DMV9VNdMeIuMV5Qh8C5OpjDjEHTJVDbtjV26t980=;
 b=UGrf0s26EL5me5kW46KXfVRd9xHlZ7R0qV75rxwISnOy8vMGd4bcJBiPOrF7zFqXPb
 UdA9goepPEgfKSasxADsdfMrQpoaHWaaK1ODJLTXzjoacThi0g/5IviN7MbLtqE+vhCO
 VkdfW11jRxzPfHypPLngpHXxnoF/uqjVwZLpb84GC9ncZgGGN85Uj2HOcayk4KJc6aqB
 kusSV/FHoQxaJ8IMI/NsYjsplKO+IJq3Ck0n3zTbi4BmCG+gAFCXevC/OyJuhbaMqazF
 NMBHqw+1TRrDtN20z2GDeJTYPC2h2V4Bh/Hlpg9HNXHBW9XojY5CYc6Ia9Rak3nU1gsn
 4pCA==
X-Gm-Message-State: APuU4Z9iUDlNWsX+BKJCKr1xYFEWZoQq0CwtCES6KFCcucNZ1Er0cjJq
 nFN21reyTQU1mwvtK+EkpbGEDLxw6rCLHVfqYl1SUNnPmC1l6RXgIbdK
X-Gm-Gg: AZFdTZfLSUs/ZURkaA6dSb3fNts0YPOjmPaE5Sgw/zlk/B71BiramR/8yA/s7sn1FXg
 XrICGeDe6/iyg3dpPVEXSG+PkLCaYkpNpiusQAT8MCywcM7NNWO1qr03WKp0B++yoP+qS/fZIa+
 veTdUUapeXOxrpEcfhtX02HjuRzbL4UKlyOAIjMZzyQw/2QGFkfEesrIjKP0sWcY4PSPFxp8BSa
 JCYnUZT8TjzoDZ+UIGF6WtMyB+q7yMRYNjKEZcl4JHe6GnO93jBvQ877X1+aheBElDE0afsgrI5
 7UtnLtVPtjDPFPpAscaeRem1AnmhG+QtCaP2NafFa6e72aJadgV5+Z4qdlvY6zBTW3qz85k8FLt
 792hK+0TaE5GjVeA92TWpijUtMiwdAf/L6/rmgyh3Visai36AlDUdmTb8Of26+B0E2DfFMFXhlE
 SUOrS/DiZD7QcU1QDTgjAKRLthkySfq1d9FopMTOKtOKqVshLe7Igyi92NdMtNYdbgu7dGGRqJ6
 twWLK67vahArqnyrlFEKozGdQQQEL69GGRdl/tDsutrnlWWuZNRjzm88/YT46w2bd7sVlalOrRn
 4y6hrv7JZ3IomkF86jsoibIalV0REmpcHCqtQQrTULT7SL61Jh5oKKtMuNl+iTJWmIXB3co0exB
 BAGuZFWwdd1PCS01KemD2Q+ZyRt3LAgk=
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id
 98e67ed59e1d1-3b41c959689mr32547173a91.42.1796028913179; 
 Mon, 30 Nov 2026 00:55:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b776a14sm23967894a91.2.2026.11.30.00.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:55:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/net: Use g_new()/g_new0() instead of
 g_malloc()/g_malloc0()
Date: Mon, 30 Nov 2026 08:55:01 +0000
Message-Id: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWZtEpyJ4FbFwGYxFSeuWNN5ds
 TnJtzi/B8dW2EEZebB8iJPFBKg4gm5qzMgofTBQQplSOsHpRMMbjmFPpL4tCtI6T3OCcFktD3J
 9uar+7fZ25m57G3DfD0D/W/FwAAAA
X-Change-ID: 20261130-hw-net-g-new-2db992338482
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Jiri Pirko <jiri@resnulli.us>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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

Replace g_malloc(sizeof(...)) and g_malloc0(sizeof(...)) calls across
hw/net/ with typed g_new() and g_new0() allocations.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/net/net_rx_pkt: Use g_new()/g_new0() instead of g_malloc()/g_malloc0()
      hw/net/rocker/rocker_fp: Use g_new0() instead of g_malloc0()
      hw/net/rocker/rocker_of_dpa: Use g_new0() instead of g_malloc0()
      hw/net/virtio-net: Use g_new()/g_new0() instead of g_malloc()/g_malloc0()

 hw/net/net_rx_pkt.c           |  4 ++--
 hw/net/rocker/rocker_fp.c     |  2 +-
 hw/net/rocker/rocker_of_dpa.c | 10 +++++-----
 hw/net/virtio-net.c           |  4 ++--
 4 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-hw-net-g-new-2db992338482

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


