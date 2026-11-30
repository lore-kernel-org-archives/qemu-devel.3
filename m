Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA80D606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2LgmxT2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrqN-0005ha-6w; Sun, 29 Nov 2026 22:14:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqL-0005hH-W8
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:18 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqK-0005cM-CM
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:17 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso4809037a91.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796008455; x=1796613255; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kfUTn5EF3G/eWWR24zIl9894PlaiYLEhuXj0RHwwlEI=;
 b=G2LgmxT2pBi6vyZZEzuYzFA6dSikDhPMHGRkqWJ4cn8XiS5kwYQBE+voqPyTznQJjT
 nbTN+gxaZ1a1exd6WX6tt+bvScZHYuZtuhmRIJJLxD+JO98FdDnNhhCPnl/DucwncCRv
 KCxNAUuspDtHVhwzGFYIN7+dqQVIe7xgy53feanfgVG9+e5xXc9mCnCbNJRnYLQfQF1A
 b31wt78/lsB5UzMLsnGseLXiRLmJ0haVR2daLBSQikmSZomvVnkfddkNG2U3yZnSKtGl
 bOIt3OpeCHf9sV9tedKaDeH6Qc+OpTV/Be0gUnk55Kts+cdP453EtugtV64wGebLLoHc
 VoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796008455; x=1796613255;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kfUTn5EF3G/eWWR24zIl9894PlaiYLEhuXj0RHwwlEI=;
 b=YijWodikCvmdL2GubnI5X0PAo8BHzw3Thi+iprY5IoHDjAGKNKR4gmLFLtoqv7wZJG
 zgH7wSNX7bT1uo54mcn32cEmnXjOlWCv9Q/uPehOmugixHhf9xunXsOJRtgnpDTpxLsi
 XKd+x8iIpfWxmSAa/Fo8r9Jz31qeEkAqW8+WAcEwkHuvRt7SdByesqOqv0TdUR+/EXJm
 oXX1ZJF3MhweUEjALY6cbLIRDd1EQzzACIvH/QeBty5NMVOF8g4B5eAY3hK4z0BFsLSd
 GNe6B10eeqbIXTb2GT1CyhkytIb8LKI2z1ExFRFa7WbOdqor9ns2QWTTKepTQeTTDfKi
 zS8g==
X-Gm-Message-State: APuU4Z+Pl6ubizEGyYLT1zeqFMotJbIQBsbrxZalpDqamdkFj+wH3hxx
 uZbx2v65Cej97BLQnGceWqbxFbc+/Lq+w7AVy7QG1MnOc/xpblpLMIMbaOG58FhC
X-Gm-Gg: AZFdTZc7xP/b8bhh8/YshIGze4JAGFxWFvY8G4KAoXoDvmFA1WwOyT6XXicEBTWuLwO
 UdXrlr6yACwiohIXuTek/oEAi3wLMz9xYix+QEw2sJEcm2aZTrejNWlWxOXSBtbGDY11BnDx2Ac
 KTJ+PQ0SBmQ8vYS2el0gO9cJL92rvEWMmcR6DAGhkV0viIjMMYVSnRWu3RyLXYWiyjVh+QbzJpE
 uGtzGWVVerVxbBZfqy+n+r2QUStVKs6kmVI/IfUKTfP9t1thLc8JQaNWczBaMzLu3cac5Typm0l
 +MMzjFA4xM8u7u3bnMsUuERu59NU00vXY4d7wPXsPNA9PKIeuHLlkrMxR4ipNbWcfpfty7HrX/L
 16S98rVMKarRHvxBBe+ofg3Hcl6DwNkXKVMVnPkSJ2Vs+s4RjUIRtXmhuqbji1NKesptWX1g9PD
 x74vivZDvlESZRWy9rvcDa8knmX2Ji+S/myNTmjV5lBFlClg+6Y25fmR/o3Ir7VvKWqOeU2H+V/
 FMpK0Hf5zj0+8pIayOsVbqZUZOBpLUu7KXxGBG/i9AfN+kcP7yTxuW8X+5g/5jDMOLpS5yzKieP
 oPFiW3rtg235OQpDCiOA1SZ+IaifOQ1jXh5y2QReXzOY3hFJ75PhGZAjEl0G9IaRCnQpmVRNUt3
 HRF/t0BmRxRgRZ26O2T2ZY+r818apOe+ouRMgzqmblXHnjEXyGQXA
X-Received: by 2002:a17:90b:3d4d:b0:3b0:a511:fb75 with SMTP id
 98e67ed59e1d1-3b41c95b149mr31723908a91.40.1796008454792; 
 Sun, 29 Nov 2026 19:14:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40578d771sm51761615a91.1.2026.11.29.19.14.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:14:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/s390x: Convert remaining s390x devices to
 Resettable interface
Date: Mon, 30 Nov 2026 03:14:09 +0000
Message-Id: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBtIoih6ldJFEn91RLRk0iKId
 ze1y2/x3kGCyBDqioMiviy8rRnmUVCY3DpCcZ9NVtvamFIrKVu9qwhBSs4vULoJlW+q4K01lLN
 3xMD7vXy+/paPnxHS70PneQFIb+MfdAAAAA==
X-Change-ID: 20261130-s390x-resettable-07c4b74cb221
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>, qemu-s390x@nongnu.org, 
 Farhan Ali <alifm@linux.ibm.com>, Jared Rossi <jrossi@linux.ibm.com>, 
 Zhuoying Cai <zycai@linux.ibm.com>, Joshua Daley <jdaley@linux.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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

This series converts the remaining s390x device models in hw/s390x/
(sclpquiesce, s390-pci-bus, ipl, and event-facility) from the deprecated
device_class_set_legacy_reset() to the three-phase ResettableClass
interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/s390x/sclpquiesce: Convert to Resettable interface
      hw/s390x/s390-pci-bus: Convert to Resettable interface
      hw/s390x/ipl: Convert to Resettable interface
      hw/s390x/event-facility: Convert to Resettable interface

 hw/s390x/event-facility.c | 8 +++++---
 hw/s390x/ipl.c            | 8 +++++---
 hw/s390x/s390-pci-bus.c   | 8 +++++---
 hw/s390x/sclpquiesce.c    | 8 +++++---
 4 files changed, 20 insertions(+), 12 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-s390x-resettable-07c4b74cb221

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


