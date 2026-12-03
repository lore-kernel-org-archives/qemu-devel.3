Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FDC606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+nV9NFo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz1w-0005FB-Ra; Thu, 03 Dec 2026 00:06:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1u-0005Eb-O6
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:50 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1t-0007qG-4n
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:50 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso9306541a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274407; x=1796879207; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oJCTlw4fSgIug7svZymwYVsdkJrdJyg2pEF6TcL9bH4=;
 b=d+nV9NFoZ+4Ph++js4FNpwU9Hd2C/YzntswAmOx2Sr5QpfhTZyLIYOZd+/DD4f3Qxs
 Gf2RzOWNtESgJzVVvM46phyRXyND2kWZl1XH4nz56Zwb/d82SFsEe4C1Rx6L6IOem776
 j3sZBCBMsSWE992D6atoVa9m22ZT3mg0qmt1PCeDTTODZ5dcDZElrY9/ZBjdXd7l8VXo
 hZUqy1D6MMXJw1n4uIrQVQluAafwMa9tQ8XFkgqtsrcTOJyP8ROiiwwFlSfVv72qcU6R
 Og43INjVK3tVtysgF+c3mhXxdAeyF6oYjqq73tB/siDG4I2MsUJUXm1l8wGiGh4mVdA1
 NiEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274407; x=1796879207;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oJCTlw4fSgIug7svZymwYVsdkJrdJyg2pEF6TcL9bH4=;
 b=rrBqiBeRqGZzISFG1R0A/W3VhwpT0/8immaZdokdkMkPYXwtTkxK/ONQXB7af3Ryzp
 3nld8yESXCjJ9mgvzoL07U7BEVZgG7qlxvVAdH9FR1a3bs8c4GlbeOirAb1hGnvcEG1a
 trZTzGKBwZSrtD44X2vfH0tBafALvukiGg3TqnvVIQ2ToOYcy2cUW+THH1BAEYo3hEkY
 21sk39/lkWbDW6noI2UHc5vbS8OYQ57O53sidcqMhZO4+K3DynYxN6buyMdkcHEnvLa6
 UBHs2KHr0T+dqPVq1UmLGDHVLrY0ZObcMy+BypyV/hCNO539KOqn6pqUSwsbTeQPNwdI
 HB0A==
X-Gm-Message-State: APuU4Z/64nQFumkZPguSAF3a3g82C4eo7MAJfD5aBPBSf25nzEIcH0E0
 6DMbReiyYUGxjxY5Ezh9E+RtI+3VSucFtv8HlgpGwx44iQw8OUwIKb31
X-Gm-Gg: AZFdTZf4j6/28XT4/fOnMU5cTQOv+X02frWAotn9VuU9MGcLwHJx1+JHk7bWAWSfy+7
 E73nR6w9KBlVT50JBJvtaLvZp/WTj6AahrTqWKtMXGoealZnT5N9hwj1t0Max9WSDG45Dv8bHI/
 7UxlRx8/fQAwcl7qVmbEyi8iiUxv9CduDufdZTiqdqP6EftzvVr0ddSaUAWRIHfJf9gH0fQpL/a
 Ay2fBR+K3gpAecGqwoZNJVp+GlrZlGYnixqfvqwqCuJxkrunL8oBkGYlWV5ea4Ze89l7V4OxgyP
 FrsFk0gLLVnv2ycakLZ2RGZMHZM/495HYXOykx8Np4lF08pl1iF9RZit9/WfQnYIRFRNNqpN1Ol
 r6OfGBDVRUjjIUN3M1ySyfFwVE3KjH5Av3YLOIPckYq7b2nz2fiuWtJnS1UICw1fcWxbEXnoOEi
 dSW5UAS7H/S+sb0z2E3eZTNp/snte4yxMI1sMMUcyK8qkhgTtEz3fvEtyXOoUu9Q8ewJmIKBDbF
 l2IOXAvCMX/WZIfVmYtM1w1levxpr/9cNSs4+ZL1OtOXZVWZQ4jISjrX9egdj1lElkRGZQTkCMM
 DVEIgQmgSewyoNYvlcPXCdVWJcIocbAR8eXh/KHJjizm9d/lPTsDEsy+YMErZeaIZ7mp22O9G7h
 5xKzpG1N6lnPbPCltSrota5Ogw3xTwQA=
X-Received: by 2002:a05:6a21:9086:b0:3f8:443c:4cda with SMTP id
 adf61e73a8af0-4014c752471mr52183883637.49.1796274407371; 
 Wed, 02 Dec 2026 21:06:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e457d1sm22550837b3a.30.2026.12.02.21.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:06:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/intc: Migrate PowerPC interrupt controllers to
 Resettable
Date: Thu, 03 Dec 2026 05:06:40 +0000
Message-Id: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLalGrmJclPKj46I0nUJIC
 Hen6vJbvLeTIguU+manjFVU5lhhLg2Ft48vsIzVZFt7NbbtOENRWGIJnFJg4+zN+fvo4SaqUcq
 YZPsNH8+/dRk+COV7oeM4AQg/ISRyAAAA
X-Change-ID: 20261203-reset-intc-ppc-15275a9dae5f
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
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

This series migrates the PowerPC interrupt controller devices
(heathrow_pic, openpic, openpic_kvm, and ppc-uic) from the deprecated
device_class_set_legacy_reset() interface to the three-phase
Resettable interface, implementing the hold phase.

In openpic, the internal reset handler call is also updated to use
device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/intc/heathrow_pic: Migrate from legacy_reset to Resettable
      hw/intc/openpic: Migrate from legacy_reset to Resettable
      hw/intc/openpic_kvm: Migrate from legacy_reset to Resettable
      hw/intc/ppc-uic: Migrate from legacy_reset to Resettable

 hw/intc/heathrow_pic.c |  7 ++++---
 hw/intc/openpic.c      | 10 +++++-----
 hw/intc/openpic_kvm.c  |  7 ++++---
 hw/intc/ppc-uic.c      |  7 ++++---
 4 files changed, 17 insertions(+), 14 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-ppc-15275a9dae5f

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


