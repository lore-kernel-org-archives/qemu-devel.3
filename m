Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8C8606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ay+UPixI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6n-00069h-Ea; Wed, 09 Dec 2026 15:17:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO60-0005OH-J0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:02 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5z-0001lt-1T
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:00 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f04b676219so9499375ad.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847418; x=1797452218; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=Ay+UPixILtGZETJvfOma+tajBjQ5QSDxPgpBumQ8Sd68DV9kKt50J1vFJODBiywInd
 ecTl2S8xdMiBTOYFPfLJPHqBZuF4wNp9+xAj580sDy0fKLg97W5BTkJpZyZgAAYsnRta
 64dKMxnzMj++oCZIq69CFmt0lFcAWP07A4t2kh44CE+F+f68uTESu69awZU2xeV/Yn6n
 n4Csy1AKtLQSBrANWN6yKiNT+baLFU35SBm5Pc0NTrz98sLLDMSMQ+sb4LKg3zUMdLYk
 A7ofLwAhgOB7IOlt6cUyMnSPXyCQRNDnKx2w7lWPZM7RcwLnpcwtEoEo7krpJ2y83XfX
 2Qwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847418; x=1797452218;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=11izCoT5lc9oBFYydzJr7MHZmob+UZCavzlgbU7GZeXemsHPNUmun7duFIBhmJtOpO
 M2SwPyAuwnfqCPEf9BsQ99h0z/Vl3UlHegX04ksXxhQBYA60psScesOLW+/Hq1UOyAOl
 ULwCBWYsE7Y9qS/jCg9vqAnbjuDonQ0YMHvAAJSdge3qChfDCjt4af+9h4ApbYf9Hvti
 2Cwfu5wklY3d19/MNv1dkCQzR8nt4+cD852ypq8xWSeVHqA/UpK0h5cfne2EvbOQ00nE
 lX0nVvFMEE8+ndznCQmd+/M7Wnfet3RnMLjghEpXxpKnsEIm3decFzLPNQYYBIhFntjz
 R+BQ==
X-Gm-Message-State: AB4q+uEnXvSbmF+xwzXxnVDRBfQCmuDLTbegVuQ+lBk0MFQfXpw92gjb
 BhytuBurqgbMU4IQzrcBH7K4yEYx4JbLOlx9csoxVMcZc6/E0vugYRTGR8M09Ij36oE=
X-Gm-Gg: AZFdTZcvGGPSSD/945KLe/TmZa2ATg6XifLEM610lyCpJeN8ki3T4G9dizsSmaoFQXv
 43SpDmJiZsQ+CqIorj6s50ECchCHx3NOlKxRRpb9o6JZSyS6o2nxWArF18dMnW1bF9/xOZT+bqJ
 a/haln5OG86aKv9lOPYhvNLiQgJm4SpeaLULG9GjBHC/VomH9pyNBF3ePXjPEpxRINYSrHxk7yd
 e0oJ8rPPTfRWBqF9C59GNe10/UtJPMjw9YQ4SP9xGWAuEpB2jDKbiILdz1MTHcDWTxA7Hj/rnVD
 sLOLXm60wS+TRUUvNw0MBsn46/dO6qvvIgluWVODQc3LBk5f/4r0At3KNNOawyVRo+LqQ2Mk/Ib
 2Nw+Hnq/M5xoyG1VGUjaV20DFWaTcbLlNIBlxxgeJJ4vGELq2fD/JV1at5C/lH2B9LcxQv4LoN4
 cYgg9pe8QACQWcv+ThwxIvuO1kDoIqf4XArnQezV5kZwHtFA75OUzrmxh8bQDKIfxCPH5HX1DYu
 Vj0In5fqxEXfpTUrYmjhMbj26lqmJTmwIrr/xqyqid4WPzikUbukcmSwoXYOy4T9v3pJ0j7G2qc
 Bkp0M9DEWFlUU2IUEaPWEO9jOlx8hQ3I5CgjxmOzpMTTpWovCja9gMo=
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id
 d9443c01a7336-2f42c559480mr38796725ad.14.1796847417386; 
 Wed, 09 Dec 2026 12:16:57 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:57 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 19/24] hw/arm/virt: Move virt_flash_create() to
 machvirt_init()
Date: Wed,  9 Dec 2026 14:16:22 -0600
Message-ID: <20261209201627.358877-20-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


