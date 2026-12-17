Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BE3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QipyNG5F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKO7-00032T-1C; Thu, 17 Dec 2026 17:55:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBQ-000251-V1
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:55 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBL-0005Vi-NK
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:40 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8e18ee32ab6so558604b3a.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543514; x=1798148314; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=QipyNG5FsRmF+HhuAiF1Uv6Sbs7Fb87YLF8L5vByVU5yXo6eQe2OOs3DPy8V+yBSWy
 qlR7gxHlKrEhYoIz5HqGLGSyINdLVVVxBnrhU3DbyYtoEuWMbO6Rq2pUaqKWh4EzPJGE
 3LNsYQzjTcEMMhLEmpjJYls89hjqQ1owE+C+2U0yaBqtzyGH+cGZtyvmuuApHLcN52U+
 azidFhSv10ajmWNdTgxzulnH0rHG0BUoifcQPdXi7C6jfVYmArGIkO5XJu0rdn4epcvU
 Lyy7NnxM54BZk5f4wNJ3fB1PH8dVAVONbmW9cAAnc3lcMQ/wl7n4vjN+Yo0EbJUgeJzp
 UE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543514; x=1798148314;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=Bo7CQTuG6ANphe034hb7NkGOBZrsCevEPhu0zsjEeTZ1xvy3u2WlvwjcTFKmhMpvss
 bJQWjCWMsJirz1LOz02HM5MhJhXzWtscITKzxOgh8pFQQNLzNrRZYTiRPR8LqZIi4mS6
 M+Gt46Hh4Jl9pAf/DvH4ckfIJYZ6DS7y5oGTrqKA0KGicMspiHu2456stDv9VczvlD0j
 3cl2bgT6mBWuZVc0qJ4yk38iVjDKfZ3bUh+MwWNFeOqx5svbTtgW0YNLDMSx9t5Bf7e9
 pVSq24spCpLd62y71TAFSfraeeXTuWay4F/TPxyriu2gwbLj+PAMoR+Pb7cuP/4e01A7
 4gtg==
X-Gm-Message-State: AB4q+uHkseAZKFD8OO3qegYsowZRqWQPsxPyAYx+2lRLd8L+YcBm9Arp
 0+naUh3A+xQxTjT0iTQpFb+f82MvCq8YNjSVY8X3BfR+2/nbLFJd4bR7DMni1mPoJgg=
X-Gm-Gg: AZFdTZcEfO5pxpM66bKoFzq32xjMbxJGZG6FEcE9JC4p4Qr0n6rhXCirH4cd1WVuvfM
 aRmzOuq4z6Ya7qXAACu47oZ1ohWHN+6+Y8dCzJE6e96L0apy7kvn0XxMSY64lrzz7+qhx5avLNG
 h4A8K1kIJ8hjxm8n6fYa0I8MiClzS1Z5C2ZNEs6UOoiZyb5mVuhBioUai5rEdEu2S1xodv4Ap8L
 vcZpJXvXZcHBN5B4jNTk3BGRpawS0LW+8To9fGbAjjLaIk/qhhPq+sV/i6R6ReVRm8x6VeIHwG9
 1Qw0zEh6sss4+hdQ6JL5kKbxa0X5gO6ViR2IHPgpI2GCQ+eon6cojC8iAcBG1BNMZkyOqz42+J9
 tnYIEoTApkUlPSHMvkfJ0bvzg84FFfjfdaXqzfBImVKN1BkZdBd/RX/P1Z5oSHtYR9uY+VXWpk0
 SUA6OQQiQK8/vjbqNOGi364YGmy0Ru9NJm3vT+VsDpiwv3VYX4MAeXA3EaWuExa1gfLRmZkmJ2U
 CVmHt/ha+BwkeX2uTORzoivJOpvoUE5haLvMsGpCTjSZGYfuhV1f4WC6UgACFHMQOeKWAoiSz7Y
 UPK2jdDTlcX85qKzZHwcX98Zgu/a1YDGeNa0okyjidf88umzHxaoNUIISQGU7vPFTvfu+7oWEME
 Q57Q9jdBo0FOZT7B8IA5vuQ==
X-Received: by 2002:a17:90a:1216:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b97013dd13mr1933519a91.14.1797543514333; 
 Thu, 17 Dec 2026 13:38:34 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:33 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 19/24] hw/arm/virt: Move virt_flash_create() to
 machvirt_init()
Date: Thu, 17 Dec 2026 15:37:52 -0600
Message-ID: <20261217213757.2945959-20-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

For confidential VMs we'll want to skip flash device creation.
Unfortunately, in virt_instance_init() the machine->cgs member has not
yet been initialized, so we cannot check whether confidential guest is
enabled. Move virt_flash_create() to machvirt_init(), where we can
access the machine->cgs member.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 9d53ed4d51ca..f1ca233a1566 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2922,6 +2922,8 @@ static void machvirt_init(MachineState *machine)
     unsigned int smp_cpus = machine->smp.cpus;
     unsigned int max_cpus = machine->smp.max_cpus;
 
+    virt_flash_create(vms);
+
     possible_cpus = mc->possible_cpu_arch_ids(machine);
 
     /*
@@ -4444,8 +4446,6 @@ static void virt_instance_init(Object *obj)
 
     vms->virtio_transports = NUM_VIRTIO_TRANSPORTS;
 
-    virt_flash_create(vms);
-
     vms->oem_id = g_strndup(ACPI_BUILD_APPNAME6, 6);
     vms->oem_table_id = g_strndup(ACPI_BUILD_APPNAME8, 8);
     cxl_machine_init(obj, &vms->cxl_devices_state);
-- 
2.53.0


