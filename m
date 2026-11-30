Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FA0606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxJ3cMSB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuZT-0006Rv-Cz; Mon, 30 Nov 2026 01:09:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ5-0006Mi-Tk
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:40 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ4-0001bI-5b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:39 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so88194405ad.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018915; x=1796623715; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kQZPDD9uZNKMDfAKxrPpWcsQTlbTCmcv9KLrAAy3d2s=;
 b=TxJ3cMSBJcb4JilKYcBqryYP7jzAU2F6ATdraxI7g9kcioFgKVZ1v42R5HJtBabP5d
 xKkyglYMgrmk1Eblsl/9g7U6tWll2H4wePKnMMH2sB0XuLl8H1ZFNA3CJBQYCBWSXGTi
 66jEWr+5wu5TgXZ/DcupdjmGlX4YjNvPsvzhVUNpWHHtBYz9SYOidG5Icr3luTBUR3Vg
 Jwrvw0fRGu7ZmlrkK7qPJcsUBI64fCQMGAW+bJQFDI9k+m6pqQAFgYnqe1S1JanFOy1d
 q9zUv49+DuwN6glRYph8IFpNyrnhiUjfFCUfnho3SlitKxC1Ct5aZgvhAig6VelcYl7W
 kntw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018915; x=1796623715;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kQZPDD9uZNKMDfAKxrPpWcsQTlbTCmcv9KLrAAy3d2s=;
 b=FkltpdPr3Cv7mtCnbWUdqzVrVRfDZCssT1un2gpocltWb4tYEDfkMUvqbQOPD2cSP2
 dqVOna+itZ0WDTjm+QbcGc5z4kdJOIdv6yxHGoP6PXab+h3j2xQdyAU0Xzq3AwLov9bC
 4XKn67caKXpszwzILiuxUPj2tUCpf1kFA/brZmF/rv34FtbqTZwAEKDBSUKpa5WpKePz
 3sJB9caSjEMF3qHUFtdJ5i6G9gNOC0jgcCwYu3h928uDsb5LIldVY+MTegu4XjjzEMqm
 QGNAz7O0nknu6GiNvYQypxGs8CcLEfsf/e0YzKgKC1oc2Lq8eGQAlPFhuJB4yKe71+DS
 LuMw==
X-Gm-Message-State: APuU4Z+dFwqgvYUigv6rdrewtYQrMSru05+cVrUlEM0Gc9UR2V8JYhFJ
 ZRVGxEEN4rfSI23My/E7kt5ILtBThSqxog9GeZ09Mp8ITlJCGA37WKD4
X-Gm-Gg: AZFdTZd6KiUCGWUBrwiVV7TpX3OZXEiwrhUnTMtNiRKKo8E5SouhV6o80KPwN1fEuxQ
 aRsTlcJBgjWmsMwit5jX9faz155mERkr5qFCaNNG2cUwRtLJ9aNNTGV6MlOK7mB0Ut1fAtZGt4J
 OhnypYWxD/Mcg9LOGiXZ33oYrPZj99wAI38eGanjxvg7rLjmdbiJ4VV3PhwKR7D+rfOKD+TxQkN
 Q3HkKsfkK1RidEXShiPwxJPqMfW9XCIBoANIvTTSU+ZUEDaI0g/6yDqUxZ2SRqKQcPN4Y8qu0ZU
 dV9P29YoKWtSQlYlaIYW+XQODxxmE7as0wXCNisHaoeLqwepJaIO0mLdt8vxfyYHSIdkVeoOKE5
 WwXzbVEgW/KD5tqNH+A7451/+Q6ByNqCUv0rSmkbo+XrSKKx6fhnUumqxFN9dkl8KqzCbyrto+H
 Mq8+KhGiYaNxVeyBuVH000p6RyFUHRpE+Qaf4VEEZOdYkhLG9JIZdYcM+dtaUteP5LfreHNDvZm
 OTrZaycnppuwuMXEFnYvX7XKKamB93VnnSDHlr7D7MI1vJgHTdVW2gSD9GSFIpK3HewTMj3MBdJ
 xxqEEITNqgu1SUnSurwU3QzpYad2Ja99JSry0JCl7eOfAKR3kfDhOYKg3ZJ+w1UZbvuCd5LMzwT
 ZQwhCWN/RTKkC+v0EfJZqGzKsbkGtTPY=
X-Received: by 2002:a17:903:41c2:b0:2ef:dd60:39c2 with SMTP id
 d9443c01a7336-2f03f1ead28mr372720185ad.29.1796018915230; 
 Sun, 29 Nov 2026 22:08:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/ppc: Convert remaining PPC devices to Resettable
 interface
Date: Mon, 30 Nov 2026 06:08:20 +0000
Message-Id: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBtIjFbpVYoLTX7rlKIhE6Ug3
 r2xLr/FezsJIkPoUewUsbHwMmeYW0Fu6ucXFPtsKnV5N8ZqFYJTEYKU+uED5XVjvW3rqrKgHIW
 Ikb//4bO7LOvwhkvnhY7jB82jFX9yAAAA
X-Change-ID: 20261130-ppc-resettable-d073d385443e
To: qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 Amit Machhiwal <amachhiw@linux.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x636.google.com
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

This series converts the remaining PowerPC device models in hw/ppc/
(pnv_psi, ppc4xx_devs, ppc4xx_sdram, ppce500_spin, spapr_cpu_core,
spapr_iommu, spapr_pci, and spapr_vio) from the deprecated
device_class_set_legacy_reset() to the three-phase ResettableClass
interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/ppc/pnv_psi: Convert to Resettable interface
      hw/ppc/ppc4xx_devs: Convert to Resettable interface
      hw/ppc/ppc4xx_sdram: Convert to Resettable interface
      hw/ppc/ppce500_spin: Convert to Resettable interface
      hw/ppc/spapr_cpu_core: Convert to Resettable interface
      hw/ppc/spapr_iommu: Convert to Resettable interface
      hw/ppc/spapr_pci: Convert to Resettable interface
      hw/ppc/spapr_vio: Convert to Resettable interface

 hw/ppc/pnv_psi.c        | 24 +++++++++++++++++-------
 hw/ppc/ppc4xx_devs.c    | 27 +++++++++++++++++----------
 hw/ppc/ppc4xx_sdram.c   | 17 +++++++++++------
 hw/ppc/ppce500_spin.c   |  9 +++++----
 hw/ppc/spapr_cpu_core.c | 13 ++++++++-----
 hw/ppc/spapr_iommu.c    |  8 +++++---
 hw/ppc/spapr_pci.c      | 14 ++++++++------
 hw/ppc/spapr_vio.c      |  8 +++++---
 8 files changed, 76 insertions(+), 44 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-ppc-resettable-d073d385443e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


