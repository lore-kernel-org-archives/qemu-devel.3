Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00931606A69D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnDrR5AW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYg3W-0003W2-41; Wed, 02 Dec 2026 03:51:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3K-0003UL-So
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:02 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3G-0000tH-TT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:00 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f11330e550so29302445ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796201457; x=1796806257; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BedqJhFMoRMjsplQXghKJnvr9RY4eoN6g3pSSFmbE9M=;
 b=CnDrR5AW8hjxPftvqyzSYqq3xoQcF9+7evypnfXhutlouZyx3OJwV0MrdxQpgThzDK
 BtFhwhXkXHGUXSOE5kG9fHayD5PQqfu+LDd+pN7yMLx2GYrmsxwxmnQVm6A1YbEAPjaY
 HIq+HtO0DsJ0ug5cppOzOwjqGMRmuEtxoH8UO9PQbwkzc9Fwowo3eKdlLg0N4Qr+ldOn
 pHWq3PcFqQOpj038HMOMtJyUi+I19qKjJId/bR6CPgDJKnYxXR4zCHZi1jEUSot6KWon
 D7VAYl6JcxxM54CvgtdKw+Iyho92QLRTrsRhkqKUCzQP+ddDTXM+NcYkWpaozTmVbdPf
 hJyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201457; x=1796806257;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BedqJhFMoRMjsplQXghKJnvr9RY4eoN6g3pSSFmbE9M=;
 b=fDrluWaDepISfe69o2YVC0ze9DXnSA2w6kCqOwr5UIvYV6tRNUYobJTPWVU3loM6mE
 3ognNUEK38k3criuSvn5uuughLlCRyrVm5GIEhp/S/0DZ74bqbpcT9dFw61jzwpxejRf
 5F9Dv3BI2hgEDhehpa7y0+X/4KY0+J4Rnx1Kav2dizZU8WRPA0gx3SIto91WzGARlD/c
 ZL7ssSlBfTrUYtyqVIxZqBMA6YxIs3s/pAgjcKxmrmo8+m+EVQufvXROxZFFBSnJoxOW
 eEXPYcvmrbckxIomCwUIWl99cA5yK8IIQgxHI002x4BbeQwNZfGcOAoAl4tcg55iWsj6
 SyOA==
X-Gm-Message-State: APuU4Z+qmQA2+1erzQK6tV/BHwpF81S3VwL76rmAIv1H+eAJRwWsYe14
 088uZ0NK/Rbn4RugTF9jyxg1yqDzMJtrBP9aCQFafcCdJwntzo93WUwnRAgUR6ST
X-Gm-Gg: AZFdTZeXTT9PU1KALzIHXdjwgjT4Je8USqrwjdhxtnR2/qxofptWjf7HJ0rMSlSgUcn
 Ie/Z0P+U+sAzHFJfaQl5UAFHsND2CZvaQhD3ry+m6BHJszhx2alCoM0g15lGu9apmSevoX6CnAO
 qy/q3meqW4ojfdZvEjZ/ixkUNDpuPo8czqV4iwUcuDHtj1sF7tgNx8xvxCjp7cTwLdDcdG3CI0o
 Rm/mYfirOR8buMkzh+hR9ZkIPI04veFxNXpfrHN4SzfqVyfjHDrc/ulcZrZklLo52YWT0y3TIST
 s9uOLAb7ZP8jMrUJFaULLlYpN60qlhmvwYbesw+s+nVVMEAuhXWQieXlZvb/sGUbP98zDZfkNoe
 QlZ5g04XGdfcYduz6dx0nckCXOOWk+riYCeeJDQl/ILd7wElBW2W7whzE+fb+/7C5i/P+WlB5Ix
 BklM/wJ8goOAwfKBpjKMxpmFpwxYKTiXM6G50coBm+ODExCgAXxscLdHTj0y9VjrCDrz2N2WA3Z
 iYFSpyWlSONN/GNAn5KsHh49n0hEGLl5wD2p3edcrkMt7oS7QZUZN/c/wbArRQbgD1UNI2Xn9W4
 tyiLvbXO7QHDBlQ/EMFGw+ZPPuIJZ9uI80jkecRuLicgUvvzq6NpWdI2lfhxpRRpK8nLwJT5wBn
 EKpEGMnxGAt71ryijdVnv3hJCWqhexiY=
X-Received: by 2002:a17:902:c941:b0:2ed:948:b68 with SMTP id
 d9443c01a7336-2f10c836de4mr190115865ad.9.1796201457367; 
 Wed, 02 Dec 2026 00:50:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f06c02a92esm178906645ad.40.2026.12.02.00.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:50:56 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v2 0/4] hw/i386: Convert x86 devices to Resettable
 interface
Date: Wed, 02 Dec 2026 08:50:50 +0000
Message-Id: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2ppOgQZd+R+GRUtHGMMrbSUaw
 r9Lce3yJOeeu0IgzxTgmq3gaeHA07iDOmXQdGZsSbDbGZRUGpVEwXmlhadAMRrbk8hLrbF05QV
 VAftq9vTg91G81z8OL/ukJqZMMjoOcfKf43LB5P2vLyiksBUWREZacnhrB8P9uZkGqLdt+wKmB
 8EswAAAAA==
X-Change-ID: 20261201-i386-resettable-356615d59124
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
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

Convert the x86 devices in hw/i386/ (AMD IOMMU, Port 0x92, KVM VAPIC,
and VMMouse) away from the deprecated device_class_set_legacy_reset()
wrapper to the ResettableClass interface (hold phase), moving towards
removing the legacy_reset callback from DeviceClass once all callers are
migrated (as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
- Changes in v2:
- hw/i386/amd_iommu: Implement exit phase instead of hold phase per
  docs/devel/reset.rst (Sairaj Kodilkar)
- Link to v1: https://lore.kernel.org/qemu-devel/20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com

---
Oscar Alejandro Sánchez Lucero (4):
      hw/i386/amd_iommu: Convert to Resettable interface
      hw/i386/port92: Convert to Resettable interface
      hw/i386/vapic: Convert to Resettable interface
      hw/i386/vmmouse: Convert to Resettable interface

 hw/i386/amd_iommu.c | 7 ++++---
 hw/i386/port92.c    | 7 ++++---
 hw/i386/vapic.c     | 7 ++++---
 hw/i386/vmmouse.c   | 7 ++++---
 4 files changed, 16 insertions(+), 12 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-i386-resettable-356615d59124

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


