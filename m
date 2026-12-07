Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D3A606A68A
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bP/nhaaz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EEIlrgU8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaa7t-0007lV-3n; Mon, 07 Dec 2026 09:55:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa7q-0007lM-Tb
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:55:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa7p-0007Dt-6t
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:55:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796655333;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
 b=bP/nhaazcsyq00CVOMSfOO3dce9bjnD2iM3LhyITagisP23F1QN0I25QwZ7EinJX6470kd
 jwOrzUAhPBLzxd/9uwYvhFpfg9WAnzQiKJ21c8Sp76vUK7a1ebmmke3Zp/IjFmd5PENkgZ
 WJz1CabptJmLw5GT3VqSTv22Y3LKUIk=
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com
 [74.125.82.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-41-ZPVU_9BAPWixWYbwLuBHYg-1; Mon, 7 Dec 2026 14:55:29 +0000
X-MC-Unique: ZPVU_9BAPWixWYbwLuBHYg-1
X-Mimecast-MFC-AGG-ID: ZPVU_9BAPWixWYbwLuBHYg_1796655328
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5f27b91so3263625c88.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 06:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796655327; x=1797260127; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
 b=EEIlrgU8wD8CFbrLihFVOFzVCAXh8Drh49naVSdTL6gOFPXwLyo1tu8+6lh0r57Llj
 z8kbfuKvESGctUobM6XySdI+CWuE47D2isicbAecxivu7Endlj2Hv0FpUTskOYWwLAgL
 hJy6mr8dz/pXdD8dtUqU67d/UIr95JVjzLQSkm2T/s2mhALzipdHM9t5EuuNF9odsaZc
 6Rd+YP6/Ysr8XSZoHa9nMEeqEURV4X7pnjqGkmDdFhEpe1prLYwpeTPGQ8mPvM8N9kK6
 8dE4QxK12EsdmFF+w9HVUU83tEIKUqI0Zt4l9dJwxZCL42qCdc6ZXDFUqITZIYs5H6nC
 CYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655327; x=1797260127;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
 b=2RdytitoFJ5a3IO/CJ64rnnSzw955HLeyryoz63WNrYtv2Gzve5WdIckWdaZ8nxPeM
 MmLankF0yLrgy5vfJX1HnnLTPh6ZDnguuoWiVLioipRxsw+CJiQMaiDqAU9YxP6m5twl
 WYkv8hjrSVcoQ34AN7siLbrREJNjle0vSO+BIGK8CjIalX0xiXcjmoXJt1jNPQx9agJl
 PHVDh3VZQm0MKYaHOlr7joFZlfXF7Z/HVBeNiCisXpPvXnVBZe9o4UG6PtxLKSLYN9n2
 EtKx+wl1mQmkV0G/sObdvjztnS5W39/5vGBd5UuY7ZsZiYDVJos9oBNTMNmpXvvSrmY7
 UWJw==
X-Forwarded-Encrypted: i=1;
 AL+hErECUw7vYIqiM9YLYo90FtagKfwJr3OziWF6Ub94AS6j8VnRuRABFaKnhnazu46/zWTbXzT4GjB/0Xq0@nongnu.org
X-Gm-Message-State: APuU4Z8YNJdQFHj3jU2DEWz5dRffL29NMc4oqZwjcLfs9NumsUWAJOw/
 aZPSEV9sS74+0UaPJTgVu8c5c4rfH4PqJPEBytoqXb0W7Ye2fcPmgstanmvVYkvQHSiS1w4i2mQ
 KhhzhP2+W1n2X15Sfnxz2sA7LZCxNznJ+/qSw70x/XDtqlNKnbVU/CmYT
X-Gm-Gg: AZFdTZcaifPnxx/TfA71QeFE3s3/X9cLQzrIKlBO4tCsF6yKk7giz966sN+rWmyOy8h
 UextpAiIIeI49bz/NbomyU7xIVihAEnPLgbtq7fK5g15wnTeJyO7FegiFeIyet/6pf2lmIQZrk5
 Q5gP9tT/CdBkWF9xjcbhqz3JYMXSwBoEOJwgaf/cJtwtqavDZmH4pQbv1poM5UFCca6+aAviveh
 P7vsKAWc5G1qWeQXQWiSxmMmb8UQ4z5mhBwa1gbqtlilCBH+xykAnK3ZT/hKM1VJMcbQBeY1b0B
 8gdmwlQ0matiiYNozxgXglV6McA7LsB2mYpd10MWXSgUVJffzJGSfMS7H//GcWkRu+48+j/JO3g
 yYyhG411MClz/0y9XRV3796ilfMZ7BB9/ZMVuse58nFYtdJAud0XUF3MCiIOfm5Fq16Wmc8pTSz
 6dwHCOkR84oA==
X-Received: by 2002:a05:701a:c9e2:20b0:1b5:bcb7:2176 with SMTP id
 a92af1059eb24-1b5d70de060mr10134050c88.16.1796655327450; 
 Mon, 07 Dec 2026 06:55:27 -0800 (PST)
X-Received: by 2002:a05:701a:c9e2:20b0:1b5:bcb7:2176 with SMTP id
 a92af1059eb24-1b5d70de060mr10134028c88.16.1796655326903; 
 Mon, 07 Dec 2026 06:55:26 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.228])
 by smtp.googlemail.com with ESMTPSA id
 a92af1059eb24-1b5d642e254sm36750505c88.4.2026.12.07.06.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:55:26 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>
Cc: Ani Sinha <anisinha@redhat.com>, qemu-trivial@nongnu.org,
 kvm@vger.kernel.org, qemu-devel@nongnu.org
Subject: [PATCH 1/3] sev: cosmetic - add a comment explaining inspection of vm
 state
Date: Mon,  7 Dec 2026 20:24:25 +0530
Message-ID: <20261207145431.51847-2-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207145431.51847-1-anisinha@redhat.com>
References: <20261207145431.51847-1-anisinha@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A comment is added that helps to clarify why we are inspecting the guest state
from a function that is called during the sev guest reset.

CC: qemu-trivial@nongnu.org
Signed-off-by: Ani Sinha <anisinha@redhat.com>
---
 target/i386/sev.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac..aee771f692 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2063,6 +2063,22 @@ static void sev_handle_reset(Object *obj, ResetType type)
     SevCommonState *sev_common = SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
     SevCommonStateClass *klass = SEV_COMMON_GET_CLASS(sev_common);
 
+    /*
+     * This callback is meant to be executed only for sev-es and sev-snp
+     * guests that are being reset. When the confidential guest is
+     * first initialized, the reset callback is called from
+     * qemu_machine_creation_done() -> qdev_machine_creation_done() ->
+     * qemu_system_reset() -> pc_machine_reset() -> qemu_devices_reset()
+     * At that point, qmp_x_exit_preconfig() -> qmp_cont() -> vm_start()
+     * has not been called yet, so the state of the VM is not in running state
+     * yet.
+     * Therefore, this check makes sure that this function bails out in this
+     * case.
+     * launch_finish() in vm initialization case is called from
+     * qpm_cont() -> vm_start() -> vm_prepare_start() -> vm_state_notify()
+     * which calls handlers registered using qemu_add_vm_change_state_handler()
+     * including sev_vm_state_change().
+     */
     if (!runstate_is_running()) {
         return;
     }
-- 
2.56.0


