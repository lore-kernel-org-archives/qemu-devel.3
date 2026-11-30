Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC02606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kya89Yle
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4Xl-00054Z-My; Mon, 30 Nov 2026 11:47:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY4Xk-00054J-AA
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:47:56 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY4Xi-0000fP-EK
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:47:56 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f04f61282dso50248245ad.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057273; x=1796662073; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CY1zu1B58pG8CpUcly1d0p2KI9w3C/awNp9b7UVqi00=;
 b=Kya89YleUmCNXL0B5KAKbj5clUFgB+rt5cfGvsD612FpAnNRUg5Q6G26lCbDh0EW+2
 OZorJYs6D9n8q8iT36V4zAgoUHw/snWu6WviukAZSBJbs7Hnwu09LL2jDzRIsmfBONqj
 R02fz7Rwts8Hj0yR/RVZfT53cNBkOk7LwQNgvFn6L8NqgbVeFfw1SCWEtTk3LTEgT9Dv
 IDoB1yLHRw9ni0cBEsLo+E0PvNzwltO6kBjkY4nMgX1I0iibXnewWcMusoOzDvvpfiaq
 FF1V+OZ+N2HD7kohgpZghP5caDWJuc+YWeJYsTvuLyn7a5EJygObQ/6Xsdi+nunCj+LF
 9LSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057273; x=1796662073;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CY1zu1B58pG8CpUcly1d0p2KI9w3C/awNp9b7UVqi00=;
 b=tDwLDaBw973hy22nt2pt0Oi+VTLdQfjPkod3Amv6A1Ehq1i1alPDyoNTPl7V7owQxC
 rzePjpnWATOLSskW2vQTzRnMZ9xKJ4fH7mfrpCYtxr/NRcvVQMV1tVZtowP8Uv43a/5N
 qW1IjV+2+a33KvtbKM4K11IQn7oUo9v+G/fUa+TibeIaUSZH6LU6XxLE7lQ0pNTTfcL+
 msuMgoRy+koodsJpgVOGybUrp4rHUYEYhhPam25TLh2EzQRr17jSuIN1/p2mZqaTQhF1
 wcWJMgGogbtJD4BVA2TS/4PfUbAzmWGl+d17NN5Axdze0a8axA1MIjuf3e6GmHBAcQqD
 Zn9w==
X-Gm-Message-State: APuU4Z98dwAq6krbJ8GzB54AHOZnPXHED9wVrJwR3Up/+2jXT5vRldTP
 2AsRN0RPGl7AQQlOY7179Rl9DhMjkr8/QcRPlhTPStLEhShpLbDfSM/G
X-Gm-Gg: AZFdTZd7Gz+u21O6EGna1GaAh+98XlGEfGiiOHsqdQ7Umiz2WVNOeGWI8JlObRO1HLV
 d9rsChxofvt7E9n5+Oq/fGYfUsGXzgQkm66GYuvPfeLHEgC4u+0UDM6QizW+WqIoW1qrJ57HUtA
 JbuO+nLMdtQ/O8A2MP/dnN2I4Jy66Q54m58bdSTRJU2LLKEqlSari7DAnBBe6BChPFdkLooG5ex
 7i3qUk6B+uP7AlbJaBfmWkZojbqSMGili/w8pNEPON8LXFAnl9O90JuDbdX18cE4fsqpT+8rN53
 GRPmZpFYJpAQxKeehmFsZnMerqilFYJzLfIXJRciup/r8mAdV6Xd5rxvizYSNMXyQq76Itk7kBL
 pH7Fl6vkiEk0hqNrLpCtV/HDHtaDUxb0jLpoYf7lcR/ij9EDjPTJLjcSPzFeVYSABzrulIS2KgS
 5VrQQElX7jXE0BvEQ+3znkNLi9ER9GDqKzMlVp+pXACvAvKI5BFc6R0zU7+O3A4sx2+GR+wmhsQ
 MkSoKz/k3S9msHN/9fl6XXf85gLa3eTVXMsbda/yKVhYARnjKrqESeNiIRO/BpH8syKnUS5Vkqq
 EmiH3FesbRHg/e5JrqTuMApTGHbGNkbWKyc60u9PvqLIHjANtXcUDZ0OxJ6fV5bPxtwiMuqomI5
 5Zu7dfUnayNUTNj110wq2Y0KY4b40G2xL
X-Received: by 2002:a17:902:e74c:b0:2f0:3e48:8ce9 with SMTP id
 d9443c01a7336-2f03f206bbdmr346536745ad.61.1796057272842; 
 Mon, 30 Nov 2026 08:47:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm18261792a12.30.2026.11.30.08.47.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:47:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/acpi: Convert remaining ACPI devices to Resettable
 interface
Date: Mon, 30 Nov 2026 16:47:46 +0000
Message-Id: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA0YFQtepbiYpH/siKhk0iKId
 zety2/x3kGKKFDqi4MivqKyLhm2LMi/eRlh5JVNdVV31jaVYb+JiVCkxG6GaR8I3DoOTRcoV1t
 EkP1/fA639eMm+PTb0HleL9t9vHMAAAA=
X-Change-ID: 20261130-acpi-resettable-47efa4baf36f
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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

Convert the remaining ACPI devices in hw/acpi/ (erst and piix4) from
the device_class_set_legacy_reset() interface to the
Resettable interface by implementing the hold phase because 
device_class_set_legacy_reset() is deprecated according to
docs/devel/reset.rst.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/acpi/erst: Convert to Resettable interface
      hw/acpi/piix4: Convert to Resettable interface

 hw/acpi/erst.c  | 6 +++---
 hw/acpi/piix4.c | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-acpi-resettable-47efa4baf36f

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


