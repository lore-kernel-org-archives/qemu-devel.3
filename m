Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAED1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIFP1XK7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrJ2-00080D-Lm; Sun, 29 Nov 2026 21:39:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIw-0007zz-OL
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:46 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIs-0002qL-QH
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:45 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0621eec70so71174025ad.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 18:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796006381; x=1796611181; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MR6kGz98dZ7XN52Oo5DyKMBbGhQhj7A/HfmY5Pb2+9g=;
 b=QIFP1XK74K0Ooo3w2zm8bDy7PRfxpNcn2HgaxUNhqZ32RUtZXLOgCBli4plSGR8rld
 0FD44fdQxpb2WaTvw8OcJngoauxMS8gGX/778PTsnhBwp+JH19f4ZVMYzz+t5cu6dS+t
 0MPyPStDqVEMLhJwqvVRIIhuRcCAMat0P7btTMd9fmnfhlX1yJQEDnYztpSPAD86xpLA
 Kw/RMX1WsgVUUsH/zsHHuy9ErguLctFOzSIKCUpd/nUBgo8js+X48qOqgMNDcasIJZ3i
 kuacRaK6fglrbuQ1g6E56C513m288Or7guAEz8s9XQpOfF+Z7qyIfADqNafCoLqrViUe
 yVgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796006381; x=1796611181;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MR6kGz98dZ7XN52Oo5DyKMBbGhQhj7A/HfmY5Pb2+9g=;
 b=sAdXHqblyeogTRQeLT7juw+xYsn1NXbLGoLe/O6hqDMD0f6lxRJNDHIlZ2ZrjT2wrH
 6bPErSok2MCjKEXITYPVq7QEtFE7v1+6nGUzvWAiSNJa9lqnpatu5YcJ9Z1IBvtAnUj9
 gdFQfN9vgrF9Ob5uoxycswGe9rGz4sOOXg4cjby9xkIeNb+Si54oTIuAIy+TYmi9AAim
 GrP82lF79pemt0OhzuEThg/dVViITg7SgWcF/dzj/9FZn54hV+C/VeCm3J8NRfLlaUs9
 T7RyqBw5Mi0bmayS4k+GHEfoB1z8h1lv4pzOlAY7vsAdSjFPvhygP6B2y37UJqX5c4zS
 j4Gg==
X-Gm-Message-State: APuU4Z9kYEJZLs3VWhGGapMksrxyDTXf7hGfU5QjVUh3PoJJyT9LfRKF
 GcU5/6w9Ofywb6B9dBVcTdpbhNSwDUz9CKoTwYNPPemXTVDddi87/ZxY
X-Gm-Gg: AZFdTZefXnN3frSi5oI0WDFfGoh8ZnxMylNzJ6Ha20nsuddfyWK9SYTiOY0Ru90ZvXV
 yamOKVbkWpuSQsyY0pGsROQbFaC/p8yppLj/NOgT5pUQkRhHS/2fRc8NFI22WJfcR9h0TcMa8MP
 WtxUIsrFDb7kv3NJOm2oWQh1CkycPp8Ad/dyCddUuxj4ouL88nDcn8yitONnfO0NiNp6OFo6Ttk
 QQJNoCTcEp31mAnlXfuvuP4bHRkutHa22hu4jYS4sJjmR0zphXz8OPY2ytvUNO3TePwMOUTxhqB
 z1k++/Dg3a4udbtphO5JPC3jZp0HOkWMPsCWRoNZzl8hmqGlInLO/XzSI48SftWJgES8tmAb2lo
 dgTHytINZLnVtt0fXT5ICSHlHgvv2MkH/ByPAYT0Jd1C9em3BMvzn6Hum0vXBMUiZeEdJ1s9P61
 5uBLrtACbE+58EApJP49HmErS1zYPG2LINRmuVh0hUnFCOiId7YJP1xt9xs8bJVvWky04kWo8oI
 1W1dbH79lb0MRAyg/Xbq2PMwEDAHhgaQXKrHk6vATvVoeeUPmTOpeoN8XGghhOhghGNni/ZgpTK
 hshaAUFsHfN9aybdTpEcif6kaIQAKk6gDvarrNOPi4Iw4PLIEB42ctZ6+c3c7hy+FWiTFjJnOM5
 6+XsfiwTDwBAUKP52uhkbnTpvRwNLQSY=
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id
 98e67ed59e1d1-3b41c9324bcmr29333368a91.39.1796006380749; 
 Sun, 29 Nov 2026 18:39:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm56301786a91.8.2026.11.29.18.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:39:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/vfio: Convert remaining VFIO devices to Resettable
 interface.
Date: Mon, 30 Nov 2026 02:39:36 +0000
Message-Id: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBvIGDDQq0gXUf/oSFHJpCKId
 29ql9/ivZMUSaD0rE5K2EVlXQr4UVE/hWWEkaGYals3zM6aPcpqEhQ5h+4NE+3g2fvQsGMq1ZY
 Q5biP7etv/XQz+vzb0HV9AaU8G15zAAAA
X-Change-ID: 20261130-vfio-resettable-f0d7177a6131
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, 
 Tony Krowiak <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
 qemu-s390x@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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

This series converts the remaining VFIO device models in hw/vfio/
(ap, ccw, and pci) from the deprecated device_class_set_legacy_reset()
to the three-phase ResettableClass interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/vfio/ap: Convert to Resettable interface
      hw/vfio/ccw: Convert to Resettable interface
      hw/vfio/pci: Convert to Resettable interface

 hw/vfio/ap.c  | 8 +++++---
 hw/vfio/ccw.c | 8 +++++---
 hw/vfio/pci.c | 8 +++++---
 3 files changed, 15 insertions(+), 9 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-vfio-resettable-f0d7177a6131

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


